# Deep cortical layers in human, chimp and macaque

Course project for Systems Genomics (MSc CBB, ETH Zurich, autumn 2026).

We looked at RNA-seq from layers L5 and L6 of prefrontal cortex in humans, chimpanzees and macaques (data from He et al. 2017, Nature Neuroscience) to see whether expression differs more between species or between layers, and which genes and pathways stand out.

## Data

23 samples from 12 individuals (4 per species), layers L5 and L6. Reads were aligned with STAR and quantified with RSEM. Raw data isn't in this repo; the SRA accessions are in `metadata/accessions.txt`.

## What's in here

- `scripts/01_expression_analysis.ipynb`: filtering, sample correlation, clustering, PCA
- `scripts/02_differential_species.ipynb`: DESeq2 (species LRT + pairwise comparisons), volcano plots, L6-only check
- `scripts/03_biological_interpretation.ipynb`: GSEA with fgsea and MSigDB gene sets
- `results/deseq2/`, `results/gsea/`: result tables
- `metadata/`: sample info and gene annotation

Everything is in R (DESeq2, tximport, biomaRt, fgsea, msigdbr, ggplot2), run on the Euler cluster.

## Main findings

- Samples cluster by species, not by layer. L5 and L6 don't separate within species on the first two PCs.
- 12,883 genes differ between species (DESeq2 LRT, padj < 0.05).
- Human and chimp are closest: 4,581 DEGs, compared to 11,021 for human vs macaque and 9,288 for chimp vs macaque.
- Running L5 and L6 separately gives fairly consistent human vs chimp differences (log2FC correlation r = 0.62).
- Oxidative phosphorylation gene sets come up in the human comparisons.

Caveats: only 4 individuals per species, L5 and L6 were pooled per individual, and bulk RNA-seq can't separate expression changes from differences in cell-type composition.

## Running it

Put the RSEM `*.genes.results` files in `results/rsem/<SRR>/`, install the R packages above, and run the notebooks in order.

## Authors

Ananda Grumbach, Guillaume Meyer, Antonio Reis
