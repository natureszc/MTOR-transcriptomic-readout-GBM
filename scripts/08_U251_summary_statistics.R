#!/usr/bin/env Rscript

parse_args <- function() { args <- commandArgs(trailingOnly = TRUE); out <- list(); if (length(args) == 0) return(out); for (i in seq(1, length(args), by = 2)) if (i + 1 <= length(args) && grepl("^--", args[i])) out[[sub("^--", "", args[i])]] <- args[i + 1]; out }

if (!interactive()) {
  args <- parse_args()
  if (!"tables" %in% names(args)) {
    message("Usage: Rscript scripts/08_U251_summary_statistics.R --tables cck8.tsv,crystal_violet.tsv,wound_healing.tsv --outdir outputs/U251")
    message("Assays provide limited phenotypic context and do not establish direct target engagement or therapeutic efficacy. Exiting.")
    quit(save = "no", status = 0)
  }
  outdir <- ifelse("outdir" %in% names(args), args$outdir, "outputs/U251")
  dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
  files <- strsplit(args$tables, ",")[[1]]
  files <- files[file.exists(files)]
  if (length(files) == 0) stop("No provided U251 summary tables were found.", call. = FALSE)
  tabs <- lapply(files, function(f) {
    sep <- ifelse(grepl("\\.csv$", f), ",", "\t")
    x <- read.table(f, sep = sep, header = TRUE, stringsAsFactors = FALSE, quote = "", comment.char = "")
    x$assay_table <- basename(f)
    x
  })
  dat <- do.call(rbind, tabs)
  write.table(dat, file.path(outdir, "U251_assay_summary_merged.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  if (all(c("assay", "group", "value") %in% colnames(dat))) {
    stat <- aggregate(value ~ assay + group, dat, function(x) c(n = length(x), mean = mean(x), sd = sd(x)))
    stat <- do.call(data.frame, stat)
    write.table(stat, file.path(outdir, "U251_basic_summary_statistics.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
    if (requireNamespace("ggplot2", quietly = TRUE)) {
      p <- ggplot2::ggplot(dat, ggplot2::aes(x = group, y = value, color = group)) +
        ggplot2::geom_boxplot(outlier.shape = NA) + ggplot2::geom_point(position = ggplot2::position_jitter(width = 0.1), size = 1) +
        ggplot2::facet_wrap(~assay, scales = "free_y") + ggplot2::theme_minimal()
      ggplot2::ggsave(file.path(outdir, "U251_basic_assay_plots.pdf"), p, width = 7, height = 4)
    }
  } else {
    message("Merged table written. Add assay, group, and value columns for basic statistics and plotting.")
  }
}
