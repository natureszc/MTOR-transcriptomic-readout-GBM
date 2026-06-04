# GitHub And Zenodo Release Report

## 1. Local Repository Path

`/Users/shenghansong/Desktop/文章/MTOR_transcriptomic_readout_GBM_code_release`

## 2. GitHub Repository URL

`https://github.com/natureszc/MTOR-transcriptomic-readout-GBM`

Remote configured locally as:

`https://github.com/natureszc/MTOR-transcriptomic-readout-GBM.git`

## 3. GitHub Visibility

Public repository URL provided by the user. Initial repository content was pushed successfully after GitHub CLI authentication was completed.

## 4. Default Branch

`main`

## 5. Release Tag

Latest release: `v1.0.1 - Zenodo archival release`

## 6. Release URL

`https://github.com/natureszc/MTOR-transcriptomic-readout-GBM/releases/tag/v1.0.1`

## 7. Zenodo Status

Enabled and archived externally by the user.

## 8. Zenodo DOI Status

Generated DOI: `10.5281/zenodo.20535294`

## 9. Zenodo Record URL

`https://doi.org/10.5281/zenodo.20535294`

## 10. Files Backfilled

GitHub URL and Zenodo DOI were backfilled into `README.md`, `CITATION.cff`, `docs/BMC_Genomics_code_availability_statement.md`, `CODE_RELEASE_REPORT.md`, and this report.

## 11. Completed Pre-Release Checks

- Confirmed required release files exist.
- Confirmed `signatures/MTOR_51_gene_panel.csv` exists.
- Ran `Rscript scripts/99_session_info.R`; generated `session_info/R_sessionInfo.txt`, which is ignored by git.
- Parsed all `scripts/*.R` successfully.
- Created initial local commit: `05affdd Initial code release for MTOR-informed transcriptomic readout manuscript`.
- Configured `origin` as `https://github.com/natureszc/MTOR-transcriptomic-readout-GBM.git`.
- Initial `git push -u origin main` succeeded after GitHub CLI authentication was completed by the user.
- GitHub URL backfill commit pushed: `75c1391 Update GitHub repository URL in release documentation`.
- GitHub release `v1.0.0` created successfully.
- Latest GitHub release reported by user: `v1.0.1 - Zenodo archival release`.
- Zenodo DOI reported by user: `10.5281/zenodo.20535294`.

## 12. Safety Scan Conclusion

- Absolute path scan for `/Users/`, `/Volumes/`, and `/home/`: no release-file hits.
- Secret keyword scan: no credential-like release-file hits. Hits were limited to explanatory text and `.git/hooks` sample content.
- Large files over 50 MB: none found.
- Raw or large data extensions (`.rds`, `.h5ad`, `.h5`, `.loom`, `.bam`, `.fastq`, `.fq`, `.tar`, `.zip`, `.gz`): none found.
- No raw sequencing data, large intermediate files, patient-identifiable data, or private credentials were detected.

## 13. Still Required Manual Steps

No remaining Zenodo setup step is required for manuscript text, because the DOI has been generated. If desired, verify that the Zenodo record metadata matches the final authors, title, and release tag `v1.0.1`.

## 14. Recommended Code Availability Statement

GitHub-only statement:

`Code supporting the MTOR-informed readout scoring, robustness analyses, and summary workflows is available at https://github.com/natureszc/MTOR-transcriptomic-readout-GBM.`

After GitHub and Zenodo:

`Code supporting the MTOR-informed readout scoring, robustness analyses, and summary workflows is available at https://github.com/natureszc/MTOR-transcriptomic-readout-GBM and archived in Zenodo under DOI: 10.5281/zenodo.20535294.`

## 15. Final Git Status

Current status before committing this final report update:

```text
75c1391 (HEAD -> main, origin/main) Update GitHub repository URL in release documentation
05affdd Initial code release for MTOR-informed transcriptomic readout manuscript
origin https://github.com/natureszc/MTOR-transcriptomic-readout-GBM.git
Ignored: session_info/R_sessionInfo.txt
```
