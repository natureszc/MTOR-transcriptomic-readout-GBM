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

Pending creation. Intended tag: `v1.0.0`.

## 6. Release URL

Pending.

## 7. Zenodo Status

Pending. Zenodo archiving has not been enabled from this session because Zenodo login/integration requires user authorization.

## 8. Zenodo DOI Status

No DOI has been generated. No DOI was invented or inserted.

## 9. Zenodo Record URL

Pending.

## 10. Files Backfilled

GitHub URL backfill is in progress for `README.md`, `CITATION.cff`, `docs/BMC_Genomics_code_availability_statement.md`, `CODE_RELEASE_REPORT.md`, and this report. Zenodo DOI has not been inserted because no DOI exists yet.

## 11. Completed Pre-Release Checks

- Confirmed required release files exist.
- Confirmed `signatures/MTOR_51_gene_panel.csv` exists.
- Ran `Rscript scripts/99_session_info.R`; generated `session_info/R_sessionInfo.txt`, which is ignored by git.
- Parsed all `scripts/*.R` successfully.
- Created initial local commit: `05affdd Initial code release for MTOR-informed transcriptomic readout manuscript`.
- Configured `origin` as `https://github.com/natureszc/MTOR-transcriptomic-readout-GBM.git`.
- Initial `git push -u origin main` succeeded after GitHub CLI authentication was completed by the user.

## 12. Safety Scan Conclusion

- Absolute path scan for `/Users/`, `/Volumes/`, and `/home/`: no release-file hits.
- Secret keyword scan: no credential-like release-file hits. Hits were limited to explanatory text and `.git/hooks` sample content.
- Large files over 50 MB: none found.
- Raw or large data extensions (`.rds`, `.h5ad`, `.h5`, `.loom`, `.bam`, `.fastq`, `.fq`, `.tar`, `.zip`, `.gz`): none found.
- No raw sequencing data, large intermediate files, patient-identifiable data, or private credentials were detected.

## 13. Still Required Manual Steps

After GitHub release creation, log into Zenodo and enable GitHub archiving for `natureszc/MTOR-transcriptomic-readout-GBM`. Copy the generated DOI back into the repository documentation once it exists.

## 14. Recommended Code Availability Statement

GitHub-only statement while Zenodo DOI is pending:

`Code supporting the MTOR-informed readout scoring, robustness analyses, and summary workflows is available at https://github.com/natureszc/MTOR-transcriptomic-readout-GBM.`

After GitHub and Zenodo:

`Code supporting the MTOR-informed readout scoring, robustness analyses, and summary workflows is available at https://github.com/natureszc/MTOR-transcriptomic-readout-GBM and archived in Zenodo under DOI: <REAL_DOI>.`

## 15. Final Git Status

Current status after GitHub URL backfill should be refreshed after the release step. Latest known state:

```text
05affdd (HEAD -> main) Initial code release for MTOR-informed transcriptomic readout manuscript
origin https://github.com/natureszc/MTOR-transcriptomic-readout-GBM.git
Ignored: session_info/R_sessionInfo.txt
```
