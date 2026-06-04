#!/usr/bin/env Rscript

parse_args <- function() {
  args <- commandArgs(trailingOnly = TRUE); out <- list()
  if (length(args) == 0) return(out)
  for (i in seq(1, length(args), by = 2)) if (i + 1 <= length(args) && grepl("^--", args[i])) out[[sub("^--", "", args[i])]] <- args[i + 1]
  out
}

extract_expr <- function(path) {
  if (!file.exists(path)) stop("Input not found: ", path, call. = FALSE)
  if (grepl("\\.rds$", path, ignore.case = TRUE)) {
    obj <- readRDS(path)
    if (!requireNamespace("Seurat", quietly = TRUE)) stop("Seurat package is required for RDS Seurat objects.", call. = FALSE)
    expr <- Seurat::GetAssayData(obj, slot = "data")
    return(list(expr = as.matrix(expr), seurat = obj))
  }
  sep <- if (grepl("\\.csv$", path, ignore.case = TRUE)) "," else "\t"
  expr <- read.table(path, sep = sep, header = TRUE, row.names = 1, check.names = FALSE, quote = "", comment.char = "")
  list(expr = as.matrix(expr), seurat = NULL)
}

if (!interactive()) {
  args <- parse_args()
  if (!"input" %in% names(args)) {
    message("Usage: Rscript scripts/02_single_cell_MTOR_rank_contrast.R --input malignant_cells.rds_or_expression.tsv --outdir outputs/single_cell")
    message("Requires user-prepared malignant-cell object from GSE131928 or equivalent processed input. Exiting.")
    quit(save = "no", status = 0)
  }
  outdir <- ifelse("outdir" %in% names(args), args$outdir, "outputs/single_cell")
  dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
  dat <- extract_expr(args$input)
  expr <- dat$expr
  if (!"MTOR" %in% rownames(expr)) stop("MTOR was not found in the expression matrix.", call. = FALSE)

  mtor <- as.numeric(expr["MTOR", ])
  q <- quantile(mtor, probs = c(0.25, 0.75), na.rm = TRUE)
  group <- rep("middle_50_excluded", length(mtor))
  group[mtor <= q[1]] <- "MTOR_lower_quartile"
  group[mtor >= q[2]] <- "MTOR_upper_quartile"
  assignment <- data.frame(cell_id = colnames(expr), MTOR_expression = mtor, MTOR_rank_group = group)
  write.table(assignment, file.path(outdir, "MTOR_quartile_group_assignment.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  if (!is.null(dat$seurat)) {
    obj <- dat$seurat
    obj$MTOR_rank_group <- group[colnames(obj)]
    cells_use <- colnames(obj)[obj$MTOR_rank_group %in% c("MTOR_upper_quartile", "MTOR_lower_quartile")]
    obj2 <- subset(obj, cells = cells_use)
    Idents(obj2) <- obj2$MTOR_rank_group
    deg <- Seurat::FindMarkers(obj2, ident.1 = "MTOR_upper_quartile", ident.2 = "MTOR_lower_quartile")
    deg$gene_symbol <- rownames(deg)
    write.table(deg, file.path(outdir, "DEG_MTOR_upper_vs_lower_quartile.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  } else {
    message("Expression matrix input detected; group assignment written. Provide a Seurat object to run FindMarkers.")
  }
}
