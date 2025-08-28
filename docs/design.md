# Design notes

- Pipeline: FASTQ ➜ QC/Trim ➜ Align (BWA-MEM2) ➜ Sort/MarkDup ➜ BQSR ➜ HaplotypeCaller ➜ VCF
- For Apple Silicon, use Docker profile `mac_docker` with `--platform linux/amd64`.
- Feature engineering joins VCF with external annotations (ClinVar, conservation scores, etc.).
- ML: start with RandomForest; optional: XGBoost/LightGBM later.
