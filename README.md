# DNA damage induces transient chromatin remodeling at primate endogenous retroviral elements in human cardiomyocytes

## Project overview

This repository contains the computational analyses, R scripts, and figure generation workflows associated with our investigation of DNA damage-induced chromatin remodeling in human induced pluripotent stem cell-derived cardiomyocytes (iPSC-CMs).

This study examines the dynamic regulation of chromatin in response to doxorubicin-induced DNA damage, with a particular focus on the epigenetic regulation of transposable elements (TEs), human endogenous retroviruses (ERVs), and their potential contributions to stress-responsive gene regulation.

## Analysis website

The analyses, associated code, results, and manuscript figures can be accessed through our workflowr website:

**[View the complete analysis website](https://reneeisnowhere.github.io/DXR_continue/)**

The website was generated using [workflowr](https://github.com/workflowr/workflowr) and R Markdown to facilitate transparent, version-controlled, and reproducible computational research.

## Experimental design

Human iPSC-CMs derived from five individuals were exposed to doxorubicin (DOX) or a vehicle control (VEH) for 24 hours. Chromatin was profiled immediately following treatment and at two subsequent recovery time points.

| Time point | Description | other names |
|---|---|---|
| 24T | Immediately following 24 hours of treatment | tx+0; TxPlus0; tx0 |
| 24R | 24 hours following treatment removal | tx+24; TxPlus24; tx24 |
| 144R | 144 hours following treatment removal | tx+144; TxPlus144; tx144 |

CUT&Tag was used to profile four histone modifications associated with distinct chromatin regulatory states:

- **H3K27ac:** Active regulatory elements
- **H3K27me3:** Polycomb-associated transcriptional repression
- **H3K36me3:** Transcription-associated gene bodies
- **H3K9me3:** Repressive heterochromatin

Histone modification profiles were integrated with chromatin accessibility, transcriptional, and genomic annotation datasets.

## Computational analyses

The analyses included in this project encompass:

- CUT&Tag quality control and peak characterization
- Identification of consensus genomic regions of interest (ROIs)
- Principal component analysis and differential enrichment analysis
- Classification of temporal responses to DNA damage
- Transposable element annotation and enrichment analysis
- Candidate cis-regulatory element (cCRE) enrichment
- Chromatin state modeling using ChromHMM
- Integration of CUT&Tag, ATAC-seq, and RNA-seq datasets
- Transcription factor binding motif enrichment
- Characterization of p53 binding motifs and half-site motifs
- Sequence alignment of MER61E and LTR10E copies to their respective consensus sequences
- Integration of publicly available p53 ChIP-seq data
- Functional and pathway enrichment analyses

## Manuscript figures

The analysis website is organized around the primary and supplementary manuscript figures.

| Figure | Description |
|---|---|
| Figure 1 | Chromatin changes in response to DNA damage |
| Figure 2 | Enrichment of MER61E and LTR10E ERV1 elements in transient-response regions |
| Figure 3 | Increased chromatin accessibility at transiently responsive MER61E and LTR10E elements |
| Figure 4 | p53 motif enrichment in transiently responsive MER61E and LTR10E elements |
| Figure 5 | De-repression of MER61E and LTR10E in response to DNA damage |
| Supplementary Figures 1–21 | Supporting analyses and additional results |

Additional exploratory analyses and intermediate analytical steps are available on the project website.

## Repository structure

| Directory or file | Description |
|---|---|
| `analysis/` | R Markdown documents containing computational analyses and figure generation code |
| `code/` | Supporting scripts, custom functions, and computational utilities |
| `data/` | Input datasets and genomic annotations retained in the repository |
| `output/` | Processed results and exported analytical outputs |
| `docs/` | Rendered HTML files and associated resources for the workflowr website |
| `figure/` | Supporting figure-related files |
| `_workflowr.yml` | workflowr project configuration |
| `WardLab.Rproj` | RStudio project file |
| `README.md` | Project overview and documentation |

## Data resources

Analyses incorporate publicly available genomic annotations and reference datasets, including:

- UCSC Genome Browser and RepeatMasker
- Dfam
- ENCODE and SCREEN
- NCBI RefSeq
- JASPAR
- MEME Suite motif databases
- NCI TP53 Database
- Human Protein Atlas
- Gene Ontology
- HGNC

Genomic coordinate-based analyses were performed using the human reference genome GRCh38 (hg38).

## Reproducibility and data availability

This project uses R, Bioconductor, R Markdown, Git, and workflowr to document computational analyses and maintain version-controlled records of analytical development.

Individual analysis pages contain code, results, and workflowr reproducibility checks, including Git repository version information and analysis history.

Some sequencing datasets, intermediate files, and large processed data objects are not included in this repository. Reproducing certain analyses locally may require access to these external datasets and intermediate files.

## Authors

E. Renee Matthews, Raodatullah O. Abodunrin, Emma M. Pfortmiller, Omar D. Johnson, John D. Hurley, Steven Yu, José A. Gutiérrez, Alyssa R. Bogar, and Michelle C. Ward.

University of Texas Medical Branch, Galveston, Texas, USA.

## Contact

For correspondence regarding this research, please contact:

**Michelle C. Ward, Ph.D.**  
Department of Biochemistry and Molecular Biology  
University of Texas Medical Branch  
Email: miward@utmb.edu

## Citation

Manuscript citation and sequencing data accession information will be provided when available.
