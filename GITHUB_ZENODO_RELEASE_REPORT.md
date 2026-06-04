# GitHub And Zenodo Release Report

## 1. Local Repository Path

`/Users/shenghansong/Desktop/文章/MTOR_transcriptomic_readout_GBM_code_release`

## 2. GitHub Repository URL

Pending. Automated repository creation is blocked because the local `gh` CLI is not installed and the available GitHub connector tools in this session do not expose a create-repository operation.

## 3. GitHub Visibility

Pending. Intended visibility: public.

## 4. Default Branch

Pending remote publication. Intended default branch: `main`.

## 5. Release Tag

Pending. Intended tag: `v1.0.0`.

## 6. Release URL

Pending.

## 7. Zenodo Status

Pending. Zenodo archiving has not been enabled from this session because Zenodo login/integration requires user authorization.

## 8. Zenodo DOI Status

No DOI has been generated. No DOI was invented or inserted.

## 9. Zenodo Record URL

Pending.

## 10. Files Backfilled

No GitHub URL or DOI was backfilled because no real URL or DOI is available yet.

## 11. Completed Pre-Release Checks

- Confirmed required release files exist.
- Confirmed `signatures/MTOR_51_gene_panel.csv` exists.
- Ran `Rscript scripts/99_session_info.R`; generated `session_info/R_sessionInfo.txt`, which is ignored by git.
- Parsed all `scripts/*.R` successfully.
- Checked current git status; repository has no commits yet and files are untracked.
- Confirmed no git remote is currently configured.

## 12. Safety Scan Conclusion

- Absolute path scan for `/Users/`, `/Volumes/`, and `/home/`: no release-file hits.
- Secret keyword scan: no credential-like release-file hits. Hits were limited to explanatory text and `.git/hooks` sample content.
- Large files over 50 MB: none found.
- Raw or large data extensions (`.rds`, `.h5ad`, `.h5`, `.loom`, `.bam`, `.fastq`, `.fq`, `.tar`, `.zip`, `.gz`): none found.
- No raw sequencing data, large intermediate files, patient-identifiable data, or private credentials were detected.

## 13. Still Required Manual Steps

Because automated GitHub repository creation is unavailable in this session, create the empty public repository manually:

1. Open `https://github.com/new`.
2. Repository name: `MTOR-transcriptomic-readout-GBM`.
3. Description: `Code supporting the manuscript "An MTOR-informed transcriptomic readout identifies spatially organized aggressive programs in glioblastoma"`.
4. Visibility: public.
5. Do not initialize with README, LICENSE, or `.gitignore`.
6. After creation, provide the real repository URL to Codex, or install and authenticate GitHub CLI with `gh auth login`.

After the repository exists, run or let Codex run:

```bash
git remote add origin <REAL_GITHUB_REPO_URL>
git add .
git commit -m "Initial code release for MTOR-informed transcriptomic readout manuscript"
git branch -M main
git push -u origin main
```

Then create release `v1.0.0`, enable Zenodo GitHub integration, and copy the resulting DOI back into the repository documentation.

## 14. Recommended Code Availability Statement

Pending GitHub URL and Zenodo DOI. After GitHub only:

`Code supporting the MTOR-informed readout scoring, robustness analyses, and summary workflows is available at <REAL_GITHUB_URL>.`

After GitHub and Zenodo:

`Code supporting the MTOR-informed readout scoring, robustness analyses, and summary workflows is available at <REAL_GITHUB_URL> and archived in Zenodo under DOI: <REAL_DOI>.`

## 15. Final Git Status

Pending. A fresh `git status` should be recorded after manual GitHub repository creation and push.
