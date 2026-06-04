# MTOR-Informed Readout Signature

`MTOR_51_gene_panel.csv` contains the finalized 51-gene MTOR-informed transcriptomic readout used for public code release. The file was copied from the locally identified balanced core panel and reformatted to include at least:

- `gene_symbol`
- `dimension`

Dimension names were harmonized from the original theme labels:

- `PI3K_AKT_MTOR`
- `Hypoxia_Stress`
- `ECM_Remodeling`
- `MES_EMT_like`
- `Migration_Invasion`

The scoring scripts use `gene_symbol` by default. The `dimension` column is used by the robustness wrapper for leave-one-dimension-out analyses.
