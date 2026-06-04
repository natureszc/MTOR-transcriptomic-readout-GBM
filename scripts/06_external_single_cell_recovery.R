#!/usr/bin/env Rscript

source("scripts/01_score_MTOR_readout.R")
parse_args <- function() { args <- commandArgs(trailingOnly = TRUE); out <- list(); if (length(args) == 0) return(out); for (i in seq(1, length(args), by = 2)) if (i + 1 <= length(args) && grepl("^--", args[i])) out[[sub("^--", "", args[i])]] <- args[i + 1]; out }

if (!interactive()) {
  args <- parse_args()
  if (!all(c("expr", "annotation", "panel") %in% names(args))) {
    message("Usage: Rscript scripts/06_external_single_cell_recovery.R --expr external_expression.tsv --annotation cell_annotation.tsv --panel signatures/MTOR_51_gene_panel.csv --outdir outputs/external_single_cell")
    message("Malignant labels may be heuristic and should be documented by the user. Exiting.")
    quit(save = "no", status = 0)
  }
  outdir <- ifelse("outdir" %in% names(args), args$outdir, "outputs/external_single_cell")
  dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
  expr <- read_table_auto(args$expr)
  panel <- read.csv(args$panel, stringsAsFactors = FALSE)
  ann <- read.table(args$annotation, sep = ifelse(grepl("\\.csv$", args$annotation), ",", "\t"), header = TRUE, stringsAsFactors = FALSE)
  if (!all(c("cell_id", "malignant_label") %in% colnames(ann))) stop("Annotation must include cell_id and malignant_label.", call. = FALSE)
  scores <- score_mtor_readout(expr, panel)
  dat <- merge(scores, ann, by.x = "sample_id", by.y = "cell_id")
  summary_tbl <- aggregate(MTOR_readout_score ~ malignant_label, dat, function(x) c(n = length(x), mean = mean(x), median = median(x), sd = sd(x)))
  summary_tbl <- do.call(data.frame, summary_tbl)
  write.table(dat, file.path(outdir, "external_single_cell_scores.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  write.table(summary_tbl, file.path(outdir, "external_single_cell_score_summary.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  if (length(unique(dat$malignant_label)) == 2) {
    wt <- wilcox.test(MTOR_readout_score ~ malignant_label, data = dat)
    writeLines(capture.output(wt), file.path(outdir, "malignant_vs_nonmalignant_wilcoxon.txt"))
  }
}
