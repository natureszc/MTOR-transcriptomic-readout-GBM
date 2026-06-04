#!/usr/bin/env Rscript

message("MTOR transcriptomic readout code release setup check")
message("R version: ", getRversion())

required_packages <- c(
  "Matrix", "dplyr", "tidyr", "readr", "ggplot2",
  "survival", "survminer", "Seurat", "GSVA", "singscore",
  "scater", "pheatmap", "ComplexHeatmap", "igraph", "spdep"
)

pkg_status <- data.frame(
  package = required_packages,
  installed = vapply(required_packages, requireNamespace, logical(1), quietly = TRUE),
  stringsAsFactors = FALSE
)

dir.create("session_info", showWarnings = FALSE, recursive = TRUE)
write.table(pkg_status, file = "session_info/package_check.tsv", sep = "\t", quote = FALSE, row.names = FALSE)

missing <- pkg_status$package[!pkg_status$installed]
if (length(missing) > 0) {
  message("Missing packages: ", paste(missing, collapse = ", "))
  message("Please install missing packages manually as needed. This script does not force-install large dependencies.")
} else {
  message("All checked packages are installed.")
}

writeLines(capture.output(sessionInfo()), "session_info/R_sessionInfo.txt")
message("Wrote session_info/package_check.tsv and session_info/R_sessionInfo.txt")
