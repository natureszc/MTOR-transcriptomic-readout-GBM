# Code Release Report

## Created Files

This release directory contains README, MIT License, Citation File Format metadata, gitignore rules, data-source documentation, signature documentation, reusable R scripts, output documentation, BMC Genomics code availability text, repository limitations, and a reproducibility checklist.

## Real Panel Located

A real 51-gene balanced MTOR-informed panel was located locally as `core_signature_balanced.tsv` and reformatted into `signatures/MTOR_51_gene_panel.csv`. The local selection summary described the balanced tier as the recommended compact panel.

## Existing Scripts Located

Multiple local analysis scripts were identified for MTOR state analysis, single-cell benchmarking, spatial scoring, bulk analyses, random gene-set controls, external single-cell validation, and final figure generation. These were not copied directly into the public release because many contain project-specific paths and full-analysis dependencies. Instead, this repository provides clean, input-driven wrappers.

## Wrapper/Skeleton Content

Scripts `02` through `08` are wrappers/skeletons that require user-prepared processed inputs. They do not redownload raw data, reproduce large database queries, or create manuscript results without real inputs.

## Items Requiring Manual Confirmation

- Confirm the final GitHub URL and update the README and manuscript statement.
- Archive the repository in Zenodo and add the DOI after it exists.
- Confirm that `signatures/MTOR_51_gene_panel.csv` matches the final Additional file 2 panel.
- Add a release `session_info/R_sessionInfo.txt` if desired.
- Run wrappers against the final processed input files before public release.

## Sensitive Information Check

The release files were written without private credentials, API tokens, patient-identifiable data, raw sequencing matrices, or hard-coded personal absolute paths.

## Suggested Upload Steps

1. Review `signatures/MTOR_51_gene_panel.csv` against the final manuscript supplement.
2. Run `Rscript scripts/00_setup.R` and `Rscript scripts/99_session_info.R`.
3. Commit the repository locally.
4. Create a public GitHub repository and push the local repository.
5. Archive the GitHub release in Zenodo and add the DOI to the manuscript Code availability statement.
