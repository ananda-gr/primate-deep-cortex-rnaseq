# Gene expression in deep cortical layers of human, chimpanzee and macaque

Comparative RNA-seq analysis of cortical layers **L5 and L6** across three primate species, asking:

> **Do deep-layer gene expression profiles differ more between species or between layers — and which genes and pathways distinguish humans from other primates?**

Course project, *Systems Genomics*, MSc Computational Biology and Bioinformatics, ETH Zurich (autumn 2026).

---

## Data

- Public bulk RNA-seq from **He et al. (2017)**, *Nature Neuroscience*: layer-resolved prefrontal cortex (rhesus macaque)
- **23 samples** from **12 individuals** (4 per species): human, chimpanzee, macaque
- Layers **L5** and **L6**
- Reads aligned with STAR and quantified with RSEM (provided as part of the course; raw data are not included in this repository; accessions are listed in [`metadata/accessions.txt`](metadata/accessions.txt))

## Pipeline

| Step | Notebook | Methods |
|---|---|---|
| 1. Exploratory analysis | [`01_expression_analysis.ipynb`](scripts/01_expression_analysis.ipynb) | TPM import, gene annotation (biomaRt), low-expression filtering, sample correlation, hierarchical clustering, PCA, highly variable genes |
| 2. Differential expression | [`02_differential_species.ipynb`](scripts/02_differential_species.ipynb) | Abundance-scaled counts (tximport), L5+L6 aggregated per individual, **DESeq2** (LRT across species + pairwise Wald tests), Cook's-distance outlier checks, volcano plots, species-specific DEG groups, L6-only sensitivity analysis |
| 3. Biological interpretation | [`03_biological_interpretation.ipynb`](scripts/03_biological_interpretation.ipynb) | **fgsea** on DESeq2-ranked genes against MSigDB collections (msigdbr), 3 comparisons × 6 collections |

Analyses were run in R (Jupyter, IR kernel) on ETH's Euler HPC cluster.

## Key results

- **Species, not layer, drives most variation.** PCA separates human, chimpanzee and macaque clearly; L5 and L6 do not separate within species on the first two PCs. Restricting to 1,361 highly variable genes sharpens the species separation.
- **12,883 genes** show species-associated expression differences (DESeq2 LRT, adjusted p < 0.05).
- **Humans and chimpanzees are most similar:** 4,581 DEGs, versus 11,021 (human–macaque) and 9,288 (chimpanzee–macaque).
- **Candidate species-distinct expression patterns:** 573 human, 391 chimpanzee, 2,035 macaque genes.
- **Layer robustness:** separate L5 and L6 analyses give moderately consistent human–chimpanzee differences (log2FC correlation r = 0.62; 1,831 shared DEGs).
- **Pathways:** oxidative phosphorylation / respiratory electron transport gene sets are enriched in the human comparisons (Hallmark, Reactome); cell-type signatures (MSigDB C8) differ between all species pairs.

Result tables: [`results/deseq2/`](results/deseq2) and [`results/gsea/`](results/gsea).

## Limitations

- Small sample size: 4 individuals per species; one chimpanzee contributes only an L6 sample.
- L5 and L6 were combined within individuals for the main analysis.
- Counts were reconstructed from RSEM TPMs; cross-species mapping and quantification biases cannot be fully excluded.
- Species-distinct classifications use exploratory thresholds and are not formal lineage-specific tests.
- Bulk RNA-seq cannot separate changes in cell-type composition from changes in expression within cell types.

## Repository structure

```
├── metadata/        sample metadata, SRA accessions, gene annotation
├── scripts/         analysis notebooks (01 → 03) and helper scripts
└── results/
    ├── deseq2/      pairwise DESeq2 results per species comparison
    └── gsea/        significant fgsea results (padj < 0.05)
```

## Reproducing

1. Obtain RSEM `*.genes.results` files for the accessions in `metadata/accessions.txt` (STAR + RSEM against each species' reference) and place them in `results/rsem/<SRR>/`.
2. Install R packages: `DESeq2`, `tximport`, `biomaRt`, `fgsea`, `msigdbr`, `dplyr`, `ggplot2`, `data.table`.
3. Run the notebooks in order: `01` → `02` → `03`.

## Reference

He, Z. et al. (2017). Comprehensive transcriptome analysis of neocortical layers in humans, chimpanzees and macaques. *Nature Neuroscience* 20, 886–895.

## Authors

Ananda Grumbach · Guillaume ([@mildgill](https://github.com/mildgill)) — ETH Zurich
