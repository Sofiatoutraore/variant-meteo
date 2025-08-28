# Variant-Météo (WIP)
**Goal:** chr22 WGS ➜ variant calling (GATK) ➜ feature engineering ➜ ML (XGBoost) to predict pathogenicity.

## Stack
Nextflow • Docker • GATK • Samtools • Python (pandas, scikit-learn, xgboost)

## Quickstart
```bash
# prerequisites: Docker Desktop + Nextflow
nextflow run workflow/main.nf -profile mac_docker --reads 'data/fastq/*.fastq.gz' --outdir results/
python src/features.py --vcf results/variants.vcf.gz --output data/features.csv
python src/train_model.py --csv data/features.csv --dest models/xgb.pkl
```

## Roadmap
- [ ] Preprocess (FastQC/Trim)  
- [ ] BWA-MEM2 align (chr22)  
- [ ] HaplotypeCaller ➜ VCF  
- [ ] Feature engineering (QUAL, DP, impact, conservation)  
- [ ] XGBoost + AUROC/PRC  
- [ ] Report & figures

## Results (to be updated)
- Runtime (Mac M2/16GB): ~XX min end-to-end
- AUROC (hold-out): ~0.8–0.9
