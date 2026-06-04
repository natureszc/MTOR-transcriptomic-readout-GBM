# MTOR-informed transcriptomic readout identifies spatially organized aggressive programs in glioblastoma

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.20535294.svg)](https://doi.org/10.5281/zenodo.20535294)

This repository contains code and documentation supporting the manuscript "An MTOR-informed transcriptomic readout identifies spatially organized aggressive programs in glioblastoma".

## Repository Scope

This code release is intended to support transparency and reproducibility for the manuscript by providing reusable scripts and documentation to:

- construct and apply the 51-gene MTOR-informed transcriptomic readout;
- score the readout in single-cell, spatial, and bulk transcriptomic datasets;
- summarize robustness analyses;
- provide analysis wrappers for spatial, patient-level, external single-cell, perturbation/dependency, and representative U251 analyses;
- document public data sources and processed input requirements.

This repository does not include:

- raw sequencing matrices from GEO or CGGA;
- restricted or very large public datasets;
- private credentials or API tokens;
- unpublished patient-identifiable data;
- any synthetic results presented as real.

## Data Sources

The manuscript used public or user-prepared processed inputs derived from the following resources: GSE131928, GSE237183/GSM7596589, GSE84465, CGGA325, CGGA693, CMap/LINCS, DepMap, CellMinerCDB/GDSC, and DrugComb/SynergyFinder. See [data/README_data_sources.md](data/README_data_sources.md) for source descriptions and expected processed input formats.

## How To Run

Install R and the packages reported by `scripts/00_setup.R`. The scripts are written as reusable wrappers and expect local processed input files. They do not automatically download raw datasets.

Recommended order:

```bash
Rscript scripts/00_setup.R
Rscript scripts/01_score_MTOR_readout.R --expr path/to/expression_matrix.tsv --panel signatures/MTOR_51_gene_panel.csv --out outputs/MTOR_scores.tsv
Rscript scripts/02_single_cell_MTOR_rank_contrast.R --input path/to/malignant_cells.rds --outdir outputs/single_cell
Rscript scripts/03_core_panel_robustness.R --expr path/to/expression_matrix.tsv --panel signatures/MTOR_51_gene_panel.csv --outdir outputs/robustness
Rscript scripts/04_spatial_readout_mapping.R --expr path/to/spot_expression.tsv --coords path/to/spatial_coordinates.tsv --panel signatures/MTOR_51_gene_panel.csv --outdir outputs/spatial
Rscript scripts/05_bulk_CGGA_patient_level_analysis.R --expr path/to/bulk_expression.tsv --clinical path/to/clinical.tsv --panel signatures/MTOR_51_gene_panel.csv --outdir outputs/bulk
Rscript scripts/06_external_single_cell_recovery.R --expr path/to/external_sc_expression.tsv --annotation path/to/cell_annotation.tsv --panel signatures/MTOR_51_gene_panel.csv --outdir outputs/external_single_cell
Rscript scripts/07_perturbation_dependency_context.R --tables path/to/context_table1.tsv,path/to/context_table2.tsv --outdir outputs/context
Rscript scripts/08_U251_summary_statistics.R --tables path/to/u251_table1.tsv,path/to/u251_table2.tsv --outdir outputs/U251
Rscript scripts/99_session_info.R
```

Some scripts require user-prepared processed files, such as Seurat objects, expression matrices, clinical survival tables, Visium spot coordinates, or already summarized perturbation/dependency tables. Expected inputs are listed in [data/input_manifest_template.tsv](data/input_manifest_template.tsv).

## Reproducibility Note

Because the original data are large and some external resources have access or license restrictions, this repository provides the core scoring code and analysis workflow wrappers rather than a complete raw-data mirror. Manuscript conclusions are supported by the results reported in Additional files 1-5. No synthetic or randomly generated example output should be interpreted as manuscript evidence.

## Citation

The associated manuscript is under consideration. Please cite the manuscript and the archived repository DOI once a Zenodo or equivalent archive is available.

Repository: https://github.com/natureszc/MTOR-transcriptomic-readout-GBM

Zenodo DOI: 10.5281/zenodo.20535294

## License

This repository is released under the MIT License.

## Contact

Corresponding authors:

- Kunjian Lei, kunjian.lei@ncu.edu.cn
- Xingen Zhu, ndefy89006@ncu.edu.cn
