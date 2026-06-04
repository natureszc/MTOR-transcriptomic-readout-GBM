#!/usr/bin/env Rscript

set.seed(20260602)
source("scripts/01_score_MTOR_readout.R")

parse_args <- function() {
  args <- commandArgs(trailingOnly = TRUE); out <- list()
  if (length(args) == 0) return(out)
  for (i in seq(1, length(args), by = 2)) if (i + 1 <= length(args) && grepl("^--", args[i])) out[[sub("^--", "", args[i])]] <- args[i + 1]
  out
}

if (!interactive()) {
  args <- parse_args()
  if (!all(c("expr", "panel") %in% names(args))) {
    message("Usage: Rscript scripts/03_core_panel_robustness.R --expr expression.tsv --panel signatures/MTOR_51_gene_panel.csv --outdir outputs/robustness")
    message("No input provided; exiting without generating results.")
    quit(save = "no", status = 0)
  }
  outdir <- ifelse("outdir" %in% names(args), args$outdir, "outputs/robustness")
  dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
  expr <- read_table_auto(args$expr)
  panel <- read.csv(args$panel, stringsAsFactors = FALSE)
  base <- score_mtor_readout(expr, panel)
  write.table(base, file.path(outdir, "observed_MTOR_readout_scores.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  panel_genes <- intersect(panel$gene_symbol, rownames(expr))
  n <- length(panel_genes)
  universe <- setdiff(rownames(expr), panel_genes)
  n_random <- as.integer(ifelse("n_random" %in% names(args), args$n_random, 100))
  random_summary <- lapply(seq_len(n_random), function(i) {
    genes <- sample(universe, n, replace = FALSE)
    tmp <- data.frame(gene_symbol = genes)
    sc <- score_mtor_readout(expr, tmp, min_genes = 1)
    data.frame(iteration = i, mean_score = mean(sc$MTOR_readout_score), sd_score = sd(sc$MTOR_readout_score))
  })
  write.table(do.call(rbind, random_summary), file.path(outdir, "random_size_matched_panel_summary.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  if ("dimension" %in% colnames(panel)) {
    loo <- lapply(unique(panel$dimension), function(d) {
      tmp <- panel[panel$dimension != d, , drop = FALSE]
      sc <- score_mtor_readout(expr, tmp)
      data.frame(left_out_dimension = d, sample_id = sc$sample_id, MTOR_readout_score = sc$MTOR_readout_score)
    })
    write.table(do.call(rbind, loo), file.path(outdir, "leave_one_dimension_out_scores.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  }

  resamp <- lapply(seq_len(n_random), function(i) {
    genes <- sample(panel_genes, max(1, floor(0.8 * n)), replace = FALSE)
    sc <- score_mtor_readout(expr, data.frame(gene_symbol = genes), min_genes = 1)
    data.frame(iteration = i, mean_score = mean(sc$MTOR_readout_score), sd_score = sd(sc$MTOR_readout_score))
  })
  write.table(do.call(rbind, resamp), file.path(outdir, "gene_resampling_80_percent_summary.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
}
