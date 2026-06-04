#!/usr/bin/env Rscript

parse_args <- function() { args <- commandArgs(trailingOnly = TRUE); out <- list(); if (length(args) == 0) return(out); for (i in seq(1, length(args), by = 2)) if (i + 1 <= length(args) && grepl("^--", args[i])) out[[sub("^--", "", args[i])]] <- args[i + 1]; out }

if (!interactive()) {
  args <- parse_args()
  if (!"tables" %in% names(args)) {
    message("Usage: Rscript scripts/07_perturbation_dependency_context.R --tables cmap.tsv,depmap.tsv,drug_sensitivity.tsv --outdir outputs/context")
    message("Reads user-prepared CMap/LINCS, DepMap, CellMinerCDB/GDSC, DrugComb/SynergyFinder summaries only. No external database query is performed.")
    message("These analyses are pathway-context support, not therapeutic validation. Exiting.")
    quit(save = "no", status = 0)
  }
  outdir <- ifelse("outdir" %in% names(args), args$outdir, "outputs/context")
  dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
  files <- strsplit(args$tables, ",")[[1]]
  files <- files[file.exists(files)]
  if (length(files) == 0) stop("No provided summary tables were found.", call. = FALSE)
  tabs <- lapply(files, function(f) {
    sep <- ifelse(grepl("\\.csv$", f), ",", "\t")
    x <- read.table(f, sep = sep, header = TRUE, stringsAsFactors = FALSE, quote = "", comment.char = "")
    x$source_table <- basename(f)
    x
  })
  merged <- do.call(rbind, tabs)
  write.table(merged, file.path(outdir, "perturbation_dependency_context_merged.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  if (requireNamespace("ggplot2", quietly = TRUE) && all(c("resource", "score") %in% colnames(merged))) {
    p <- ggplot2::ggplot(merged, ggplot2::aes(x = resource, y = score)) +
      ggplot2::geom_boxplot(outlier.size = 0.5) + ggplot2::theme_minimal() +
      ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 45, hjust = 1))
    ggplot2::ggsave(file.path(outdir, "context_score_summary.pdf"), p, width = 7, height = 4)
  }
}
