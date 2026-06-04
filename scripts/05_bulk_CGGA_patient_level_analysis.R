#!/usr/bin/env Rscript

source("scripts/01_score_MTOR_readout.R")
parse_args <- function() { args <- commandArgs(trailingOnly = TRUE); out <- list(); if (length(args) == 0) return(out); for (i in seq(1, length(args), by = 2)) if (i + 1 <= length(args) && grepl("^--", args[i])) out[[sub("^--", "", args[i])]] <- args[i + 1]; out }

if (!interactive()) {
  args <- parse_args()
  if (!all(c("expr", "clinical", "panel") %in% names(args))) {
    message("Usage: Rscript scripts/05_bulk_CGGA_patient_level_analysis.R --expr bulk_expression.tsv --clinical clinical.tsv --panel signatures/MTOR_51_gene_panel.csv --outdir outputs/bulk")
    message("This wrapper assesses patient-level association only; it is not a clinical prognostic model. Exiting.")
    quit(save = "no", status = 0)
  }
  if (!requireNamespace("survival", quietly = TRUE)) stop("Package survival is required.", call. = FALSE)
  outdir <- ifelse("outdir" %in% names(args), args$outdir, "outputs/bulk")
  dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
  expr <- read_table_auto(args$expr)
  panel <- read.csv(args$panel, stringsAsFactors = FALSE)
  clinical <- read.table(args$clinical, sep = ifelse(grepl("\\.csv$", args$clinical), ",", "\t"), header = TRUE, stringsAsFactors = FALSE)
  needed <- c("sample_id", "time", "event")
  if (!all(needed %in% colnames(clinical))) stop("Clinical table must include sample_id, time, event.", call. = FALSE)
  scores <- score_mtor_readout(expr, panel)
  scores$MTOR_readout_z <- as.numeric(scale(scores$MTOR_readout_score))
  dat <- merge(clinical, scores, by = "sample_id")
  cutoff <- ifelse("cutoff" %in% names(args), as.numeric(args$cutoff), median(dat$MTOR_readout_z, na.rm = TRUE))
  dat$MTOR_readout_group <- ifelse(dat$MTOR_readout_z >= cutoff, "high", "low")
  fit <- survival::coxph(survival::Surv(time, event) ~ MTOR_readout_z, data = dat)
  s <- summary(fit)
  cox_out <- data.frame(
    term = rownames(s$coefficients),
    HR = s$coefficients[, "exp(coef)"],
    CI_lower = s$conf.int[, "lower .95"],
    CI_upper = s$conf.int[, "upper .95"],
    p_value = s$coefficients[, "Pr(>|z|)"]
  )
  write.table(dat, file.path(outdir, "bulk_patient_level_scores.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  write.table(cox_out, file.path(outdir, "bulk_cox_association_summary.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  km <- survival::survfit(survival::Surv(time, event) ~ MTOR_readout_group, data = dat)
  writeLines(capture.output(km), file.path(outdir, "bulk_KM_summary.txt"))
}
