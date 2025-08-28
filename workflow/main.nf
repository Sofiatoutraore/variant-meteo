nextflow.enable.dsl=2

params.reads  = params.reads  ?: 'data/fastq/*.fastq.gz'
params.outdir = params.outdir ?: 'results'

process QC {
  tag "$sample_id"
  echo true
  input:
    tuple val(sample_id), path(reads)
  output:
    tuple val(sample_id), path("qc_${sample_id}.txt")
  """
  echo "FastQC placeholder for ${sample_id}" > qc_${sample_id}.txt
  """
}

process ALIGN {
  tag "$sample_id"
  echo true
  input:
    tuple val(sample_id), path(reads)
  output:
    tuple val(sample_id), path("${sample_id}.bam")
  """
  echo "BWA-MEM2 alignment placeholder for ${sample_id}" > ${sample_id}.bam
  """
}

process CALL_VARIANTS {
  tag "$sample_id"
  echo true
  input:
    tuple val(sample_id), path(bam)
  output:
    path("variants_${sample_id}.vcf.gz")
  """
  echo "##fileformat=VCFv4.2" > variants_${sample_id}.vcf
  echo -e "#CHROM\tPOS\tID\tREF\tALT\tQUAL\tFILTER\tINFO" >> variants_${sample_id}.vcf
  echo -e "22\t16050075\trs1\tA\tG\t60\tPASS\tDP=20" >> variants_${sample_id}.vcf
  bgzip -c variants_${sample_id}.vcf > variants_${sample_id}.vcf.gz
  """
}

workflow {
  Channel
    .fromFilePairs(params.reads, flat: true)
    .map { id, reads -> tuple(id.replaceAll(/\.fastq\.gz$/, ''), reads) }
    .set { READS }

  QC(READS)
  ALIGN(READS)
  CALL_VARIANTS(ALIGN.out)
}
