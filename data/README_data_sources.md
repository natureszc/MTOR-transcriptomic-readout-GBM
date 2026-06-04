# Data Sources And Processed Input Requirements

This repository does not redistribute raw sequencing matrices, restricted clinical files, or very large public datasets. All raw data should be obtained from the original public repositories or database websites and processed locally before running the wrapper scripts.

## Public and External Resources

- **GSE131928**: single-cell RNA-seq dataset used for malignant-cell MTOR-ranked contrast and readout derivation.
- **GSE237183 / GSM7596589**: 10x Visium spatial transcriptomic GBM section used for spatial mapping.
- **GSE84465**: external single-cell dataset used for recovery analysis.
- **CGGA325 and CGGA693**: bulk glioma cohorts used for patient-level analyses.
- **CMap/LINCS**: perturbational reversal context.
- **DepMap**: gene dependency context.
- **CellMinerCDB/GDSC**: drug-sensitivity compatibility context.
- **DrugComb/SynergyFinder**: combination context.

## Processed Inputs

Scripts in this repository expect processed local inputs, such as expression matrices with gene symbols, Seurat objects, Visium spot coordinates, clinical survival tables, or pre-summarized dependency and perturbation tables. They do not query external databases automatically.
