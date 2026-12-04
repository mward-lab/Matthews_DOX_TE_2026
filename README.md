# DNA damage induces transient chromatin remodeling at primate endogenous retroviral elements in human cardiomyocytes

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24846802.svg)](https://doi.org/10.5281/zenodo.24846802)

## Project overview

This repository contains the computational analyses, R scripts, and figure generation workflows associated with our investigation of DNA damage-induced chromatin remodeling in human induced pluripotent stem cell-derived cardiomyocytes (iPSC-CMs).

This study examines the dynamic regulation of chromatin in response to doxorubicin-induced DNA damage, with a particular focus on the epigenetic regulation of transposable elements (TEs), human endogenous retroviruses (ERVs), and their potential contributions to stress-responsive gene regulation.

## Analysis website

The analyses, associated code, results, and manuscript figures can be accessed through our workflowr website:

**[View the complete analysis website](https://mward-lab.github.io/Matthews_DOX_TE_2026/)**

The website was generated using [workflowr](https://github.com/workflowr/workflowr) and R Markdown to facilitate transparent, version-controlled, and reproducible computational research.

## Data availability

| Resource | Location |
|---|---|
| Raw sequencing reads (fastq), peak files (narrowPeak), count tables, and bigWig tracks | GEO accession **[FILL IN: GSEXXXXXX]** |
| Archived release of this repository | Zenodo, DOI **[FILL IN: 10.5281/zenodo.24846802]** |
| Source repository | https://github.com/mward-lab/Matthews_DOX_TE_2026/ |
| Analysis website | https://mward-lab.github.io/Matthews_DOX_TE_2026/ |

Genomic coordinate-based analyses use the human reference genome GRCh38 (hg38).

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

### File naming in the GEO deposit

Deposited files are named `Histone_Individual_Treatment_Time`, using the `TxPlus*` time labels above (24T = `TxPlus0`, 24R = `TxPlus24`, 144R = `TxPlus144`). Examples:

```
H3K27ac_Ind1_DOX_TxPlus24_R1.fastq.gz      # paired-end reads (R1/R2)
H3K27ac_Ind1_DOX_TxPlus24_FINAL_peaks.narrowPeak
H3K27me3_VEH_TxPlus0_group.bw              # group-level bigWig tracks
```

Original sequencing-core library IDs (`MCW_CT_ROA_*`) are linked to the sample metadata and are in `data/sample_info.tsv`. 5FU-treated libraries were not deposited.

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
| `code/tacc/` | Shell and SLURM scripts run on the TACC high-performance computing system (see below) |
| `data/` | Input datasets and genomic annotations retained in the repository |
| `output/` | Processed results and exported analytical outputs |
| `docs/` | Rendered HTML files and associated resources for the workflowr website |
| `figure/` | Supporting figure-related files |
| `_workflowr.yml` | workflowr project configuration |
| `WardLab.Rproj` | RStudio project file |
| `LICENSE` | Software license |
| `README.md` | Project overview and documentation |

## Scripts run on TACC (`code/tacc/`)

Read processing, peak calling, and file preparation for GEO were run on TACC. Final processing of all samples was performed by Steven Yu. The scripts below for alignment, adapter trimming, FastQC, sorting, and filtering were used on the initial subset only. The scripts are provided for transparency; they contain placeholders (`YOUR_ALLOCATION`, `/path/to/...`) that must be edited before use.

| Script | Purpose |
|---|---|
| `fastqc.slurm` | Assess raw FASTQ sequencing quality using FastQC. |
| `cut-adapt.sh` | Remove adapter sequences from sequencing reads using Cutadapt. |
| `alignment_5fu.slurm` | Align sequencing reads for the 5FU sample collection to the reference genome. |
| `alignmentset1.slurm` | Perform sequencing read alignment for a designated sample subset. |
| `alignmenttrial.slurm` | Test sequencing read alignment settings. |
| `aligntest.slurm` | Perform preliminary alignment testing. |
| `Sort_and_bam.slurm` | Convert alignment files to BAM format and sort them. |
| `Sort_and_bam_first.slurm` | Earlier or sample-specific version of BAM conversion and sorting. |
| `sorting_bams.slurm` | Sort BAM files for downstream analysis. |
| `chrM_filter.slurm` | Remove mitochondrial chromosome reads from BAM files. |
| `chrM_filter_last.slurm` | Perform mitochondrial read filtering on an additional sample batch. |
| `remove_5FU.sh` | Remove or exclude files associated with 5FU samples. |
| `merge_replicates.slurm` | Merge replicate BAM files for condition-level analyses. |
| `rename_peaks.sh` | Renames narrowPeak files and moves them from per-histone folders to one directory |
| `md5.sh` | Computes MD5 checksums for the files deposited at GEO |

For transparency, the files below are those used to process and generate ChromHMM analysis and transcription factor motif analysis using MEME Suite tools.

| Script | Use |
|---|---|
| `makecellmark.slurm` | Generate the ChromHMM cell-mark input table linking experimental conditions, histone modifications, and input files. |
| `make_cellfile_custom.slurm` | Generate a customized ChromHMM cell-mark input table. |
| `Binarization.slurm` | Binarize histone modification BAM files using ChromHMM BinarizeBam with 200 bp genomic bins. |
| `binarize_bams.slurm` | Alternative implementation of ChromHMM BAM binarization. |
| `Learn_model.slurm` | Train ChromHMM models for chromatin state identification. |
| `LM_parallel.slurm` | Parallelize ChromHMM model training. |
| `Random_learn_model.slurm` | Train ChromHMM models using alternative random initialization. |
| `Final_16_model.slurm` | Train the final 16-state ChromHMM model using a fixed random seed of 123 and a maximum of 1,000 iterations. |
| `AIC_BIC_fetch.sh` | Extract final log-likelihood values from ChromHMM training logs and calculate AIC and BIC for model comparison. |
| `calc_AIC_BIC.sh` | Alternative script for calculating AIC and BIC model selection metrics. |
| `Enrichment_calc.slurm` | Calculate genomic annotation enrichment for the final 16-state model using ChromHMM's built-in hg38 annotations and OverlapEnrichment. |
| `My_enrichment_files.slurm` | Calculate chromatin state enrichment using custom genomic annotations. |
| `bed_2_fasta.sh` | Extract genomic DNA sequences corresponding to BED intervals and generate FASTA files. |
| `All_roi_test.slurm` | Perform XSTREME motif discovery on the complete H3K27ac ROI sequence set. |
| `H3K27ac_enrich_400.slurm` | Perform motif enrichment analysis of H3K27ac Set_2 relative to Set_1 using alternative 400 bp sequences. |
| `H3K27ac_enrich_400_set3.slurm` | Perform motif enrichment analysis of H3K27ac Set_3 using 400 bp sequences. |
| `H3K27ac_enrich_600.slurm` | Perform H3K27ac motif enrichment analysis using 600 bp sequences. |
| `H3K27ac_concat_alt_400_set2.slurm` | Perform XSTREME on alternative concatenated 400 bp Set_2 sequences relative to Set_1. |
| `H3K27ac_concat_alt_400_set3.slurm` | Perform XSTREME on alternative concatenated 400 bp Set_3 sequences. |
| `H3K27ac_set_2_a_enrich.slurm` | Perform motif enrichment analysis of H3K27ac Set_2A relative to Set_1. |
| `H3K27ac_set_2_b_enrich.slurm` | Perform motif enrichment analysis of H3K27ac Set_2B. |
| `H3K27ac_set_3_a_enrich.slurm` | Perform motif enrichment analysis of H3K27ac Set_3A. |
| `H3K27ac_set_3_b_enrich.slurm` | Perform motif enrichment analysis of H3K27ac Set_3B. |
| `H3K27me3_enrich_400.slurm` | Perform motif enrichment analysis of H3K27me3 Set_2 relative to Set_1 using 400 bp sequences. |
| `H3K36me3_enrich_400.slurm` | Perform H3K36me3 motif enrichment analysis using 400 bp sequences. |
| `H3K9me3_enrich_400.slurm` | Perform H3K9me3 motif enrichment analysis using 400 bp sequences. |
| `H3K9me3_enrich_600.slurm` | Perform H3K9me3 motif enrichment analysis using 600 bp sequences. |

Software and versions used on TACC: deepTools 3.5.5, MEME Suite tools 5.5.8, Samtools 1.9, Bowtie2 2.5.4, GATK4 4.1 (TACC module), MACS3 3.1.0.

## Software

R, Bioconductor, R Markdown, Git, and workflowr were used to document the analyses. Session information (R version and package versions) is included at the bottom of each rendered analysis page. [FILL IN: R and Bioconductor versions, and `renv` if used.]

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

## Reproducibility

Individual analysis pages contain code, results, and workflowr reproducibility checks, including Git repository version information and analysis history.

Raw sequencing data and larger processed files are deposited at GEO (accession above) and are not stored in this repository. To rerun the analyses locally, download them from GEO and place them in the locations referenced by the analysis files; paths beginning with `C:/Users/...` or `/scratch/...` in the code are examples and must be changed to your own locations. To rebuild the website:

```r
workflowr::wflow_build()
```

## License

Code is released under the [MIT License](LICENSE).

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

If you use this code, please cite the manuscript ([FILL IN: reference when available]) and the archived release:

> Matthews ER, Abodunrin RO, Pfortmiller EM, Johnson OD, Hurley JD, Yu S, Gutiérrez JA, Bogar AR, Ward MC. ([FILL IN: year]). *[FILL IN: repository title]* (Version [FILL IN: v1.0.0]) [Software]. Zenodo. https://doi.org/10.5281/zenodo.24845802

Sequencing data are available at GEO under accession [FILL IN: GSEXXXXXX].
