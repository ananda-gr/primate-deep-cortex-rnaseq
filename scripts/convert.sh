#line for conversion 23 SRA files to FASTQ.
set -euo pipefail

BASE="/cluster/scratch/$USER/systems_genomics/task9"
LIST="$HOME/systems_genomics/task9/metadata/accessions.txt"
TOOLS="$HOME/miniconda3/envs/systems_genomics/bin"

ACCESSION=$(sed -n "${SLURM_ARRAY_TASK_ID}p" "$LIST")

cd "$BASE/rawdata"

echo "Converting $ACCESSION"

"$TOOLS/fasterq-dump" \
  "$ACCESSION/$ACCESSION.sra" \
  --split-files \
  -e 2 \
  -O "$BASE/rawdata" \
  -t "$BASE/rawdata"

echo "Finished $ACCESSION"

