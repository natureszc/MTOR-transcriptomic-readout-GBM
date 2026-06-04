#!/usr/bin/env Rscript

parse_args <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  out <- list()
  if (length(args) == 0) return(out)
  for (i in seq(1, length(args), by = 2)) {
    if (i + 1 <= length(args) && grepl("^--", args[i])) {
      out[[sub("^--", "", args[i])]] <- args[i + 1]
    }
  }
  out
}

read_table_auto <- function(path) {
  if (!file.exists(path)) stop("Input file not found: ", path, call. = FALSE)
  sep <- if (grepl("\\.csv$", path, ignore.case = TRUE)) "," else "\t"
  read.table(path, sep = sep, header = TRUE, row.names = 1, check.names = FALSE, quote = "", comment.char = "")
}

score_mtor_readout <- function(expr, gene_panel, gene_col = "gene_symbol", sample_axis = c("columns", "rows"), min_genes = 10) {
  sample_axis <- match.arg(sample_axis)
  if (is.data.frame(expr)) expr <- as.matrix(expr)
  expr <- as.matrix(expr)
  storage.mode(expr) <- "numeric"

  if (sample_axis == "rows") expr <- t(expr)
  if (is.null(rownames(expr)) || is.null(colnames(expr))) {
    stop("Expression matrix must have gene IDs as row names and sample/cell/spot IDs as column names.", call. = FALSE)
  }
  if (!gene_col %in% colnames(gene_panel)) {
    stop("Gene panel is missing required column: ", gene_col, call. = FALSE)
  }

  panel_genes <- unique(as.character(gene_panel[[gene_col]]))
  detected <- intersect(panel_genes, rownames(expr))
  missing <- setdiff(panel_genes, rownames(expr))
  if (length(detected) < min_genes) {
    warning("Only ", length(detected), " panel genes detected. Scores may be unstable.")
  }
  if (length(detected) == 0) stop("No panel genes were detected in the expression matrix.", call. = FALSE)

  z <- t(scale(t(expr[detected, , drop = FALSE])))
  z[is.na(z)] <- 0
  scores <- colMeans(z, na.rm = TRUE)

  data.frame(
    sample_id = names(scores),
    MTOR_readout_score = as.numeric(scores),
    n_panel_genes_detected = length(detected),
    n_panel_genes_missing = length(missing),
    stringsAsFactors = FALSE
  )
}

if (!interactive() && sys.nframe() == 0) {
  args <- parse_args()
  if (!all(c("expr", "panel") %in% names(args))) {
    message("Usage: Rscript scripts/01_score_MTOR_readout.R --expr expression.tsv --panel signatures/MTOR_51_gene_panel.csv --out outputs/MTOR_scores.tsv [--sample_axis columns]")
    message("No input provided; exiting without generating results.")
    quit(save = "no", status = 0)
  }
  out <- ifelse("out" %in% names(args), args$out, "outputs/MTOR_scores.tsv")
  sample_axis <- ifelse("sample_axis" %in% names(args), args$sample_axis, "columns")
  dir.create(dirname(out), showWarnings = FALSE, recursive = TRUE)
  expr <- read_table_auto(args$expr)
  panel <- read.csv(args$panel, stringsAsFactors = FALSE)
  scores <- score_mtor_readout(expr, panel, sample_axis = sample_axis)
  write.table(scores, out, sep = "\t", quote = FALSE, row.names = FALSE)
  message("Wrote ", out)
}
