#!/usr/bin/env Rscript

dir.create("session_info", showWarnings = FALSE, recursive = TRUE)
writeLines(capture.output(sessionInfo()), "session_info/R_sessionInfo.txt")
message("Wrote session_info/R_sessionInfo.txt")
