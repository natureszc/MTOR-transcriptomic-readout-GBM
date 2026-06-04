#!/usr/bin/env Rscript

source("scripts/01_score_MTOR_readout.R")
parse_args <- function() { args <- commandArgs(trailingOnly = TRUE); out <- list(); if (length(args) == 0) return(out); for (i in seq(1, length(args), by = 2)) if (i + 1 <= length(args) && grepl("^--", args[i])) out[[sub("^--", "", args[i])]] <- args[i + 1]; out }

if (!interactive()) {
  args <- parse_args()
  if (!all(c("expr", "panel") %in% names(args))) {
    message("Usage: Rscript scripts/04_spatial_readout_mapping.R --expr spot_expression.tsv --coords spatial_coordinates.tsv --panel signatures/MTOR_51_gene_panel.csv --outdir outputs/spatial")
    message("No input provided; exiting without generating results.")
    quit(save = "no", status = 0)
  }
  outdir <- ifelse("outdir" %in% names(args), args$outdir, "outputs/spatial")
  dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
  expr <- read_table_auto(args$expr)
  panel <- read.csv(args$panel, stringsAsFactors = FALSE)
  scores <- score_mtor_readout(expr, panel)
  write.table(scores, file.path(outdir, "spatial_spot_MTOR_readout_scores.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  if ("coords" %in% names(args) && file.exists(args$coords)) {
    coords <- read.table(args$coords, sep = ifelse(grepl("\\.csv$", args$coords), ",", "\t"), header = TRUE, stringsAsFactors = FALSE)
    id_col <- intersect(c("spot_id", "barcode", "sample_id"), colnames(coords))[1]
    x_col <- intersect(c("x", "pxl_col_in_fullres", "imagecol"), colnames(coords))[1]
    y_col <- intersect(c("y", "pxl_row_in_fullres", "imagerow"), colnames(coords))[1]
    if (!any(is.na(c(id_col, x_col, y_col)))) {
      plot_df <- merge(scores, coords, by.x = "sample_id", by.y = id_col)
      write.table(plot_df, file.path(outdir, "spatial_scores_with_coordinates.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
      if (requireNamespace("ggplot2", quietly = TRUE)) {
        p <- ggplot2::ggplot(plot_df, ggplot2::aes(x = .data[[x_col]], y = .data[[y_col]], color = MTOR_readout_score)) +
          ggplot2::geom_point(size = 1) + ggplot2::coord_equal() + ggplot2::theme_minimal() +
          ggplot2::scale_color_viridis_c()
        ggplot2::ggsave(file.path(outdir, "spatial_MTOR_readout_score_map.pdf"), p, width = 6, height = 5)
      }
      if (requireNamespace("spdep", quietly = TRUE)) {
        xy <- as.matrix(plot_df[, c(x_col, y_col)])
        nb <- spdep::knn2nb(spdep::knearneigh(xy, k = 6))
        lw <- spdep::nb2listw(nb, style = "W")
        moran <- spdep::moran.test(plot_df$MTOR_readout_score, lw)
        writeLines(capture.output(moran), file.path(outdir, "morans_I_MTOR_readout.txt"))
      } else {
        message("Package spdep not installed; Moran's I skipped.")
      }
    } else {
      message("Coordinate table must contain spot_id/barcode/sample_id plus x/y coordinate columns. Coordinate outputs skipped.")
    }
  }
}
