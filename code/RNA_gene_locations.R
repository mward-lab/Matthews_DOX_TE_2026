### making RNA gene set for H3K36me3 mapping of signal


library(tidyverse)
library(rtracklayer)
library(readxl)

RNA_toptable_24T <- read_excel("C:/Users/renee/Other_projects_data/DXR_data/DXR_RNA_data/Pfortmiller_S2_Appendix_251213.xlsx",
                               sheet = "Table_S3", skip = 1)



expressed_ids <-RNA_toptable_24T %>%
  pull(Entrez_ID) %>%
  as.character() %>%
  unique()

genes_gr <- import("data/Bed_exports/hg38_genes.bed")

expressed_genes_gr <- genes_gr[
  as.character(mcols(genes_gr)$name) %in% expressed_ids
]

not_expressed_genes_gr <- genes_gr[!genes_gr$name %in% expressed_ids
]
export(
  expressed_genes_gr,
  "data/hg38_expressed_RNA_genes.bed"
)

export(
  not_expressed_genes_gr,
  "data/Bed_exports/hg38_notexpressed_RNA_genes.bed"
)

##################################

#### Bivalent genes taken from mSIGDB. MIKKELSEN_ES_ICP_WITH_H3K4ME3_AND_H3K27ME3
##data set.

library(msigdbr)
library(org.Hs.eg.db)
library(AnnotationDbi)


# mikkelsen_bivalent <- msigdbr(
#   db_species = "HS",
#   species = "Homo sapiens",
#   category = "C2",
#   subcategory = "CGP"
# ) %>%
#   filter(
#     gs_name %in% c(
#       "MIKKELSEN_ES_HCP_WITH_H3K4ME3_AND_H3K27ME3",
#       "MIKKELSEN_ES_ICP_WITH_H3K4ME3_AND_H3K27ME3",
#       "MIKKELSEN_ES_LCP_WITH_H3K4ME3_AND_H3K27ME3"
#     )
#   )
#
# bivalent_genes <- unique(mikkelsen_bivalent$gene_symbol)
#
# head(bivalent_genes)
# length(bivalent_genes)
#
# bivalent_id_map <- AnnotationDbi::select(
#   org.Hs.eg.db,
#   keys = bivalent_genes,
#   keytype = "SYMBOL",
#   columns = c("SYMBOL", "ENTREZID")
# )
# n_distinct(bivalent_id_map$SYMBOL)
# length(bivalent_genes)
#
# setdiff(bivalent_genes, bivalent_id_map$SYMBOL)
#
# bivalent_genes_gr <- genes_gr[as.character(mcols(genes_gr)$name) %in% bivalent_id_map$ENTREZID]
#
# export(
#   bivalent_genes_gr,
#   "data/Bed_exports/hg38_Mikkelsen_bivalent_gene_bodies.bed"
# )

#####Downloaded gene data set from

organogenesis_gene_list <- read_delim("C:/Users/renee/Other_projects_data/DXR_data/downloaded_organogenesis_data.txt",
                                            delim = "\t", escape_double = FALSE,
                                            col_names = FALSE, trim_ws = TRUE)


organo_gene_list <- organogenesis_gene_list %>%
  dplyr::rename("gene_name"=X2) %>%
  distinct(gene_name) %>%
  pull(gene_name)

organo_entrezid <- AnnotationDbi::select(
  org.Hs.eg.db,
  keys = organo_gene_list,
  keytype = "SYMBOL",
  columns = c("SYMBOL", "ENTREZID"))

organogenesis_genes_gr <- genes_gr[as.character(mcols(genes_gr)$name) %in% organo_entrezid$ENTREZID]

export(
  organogenesis_genes_gr,
  "data/Bed_exports/hg38_organogenesis_GO-0048513.bed"
)

### to just get the promotor region of this geneset
dev_promoters <- promoters(
  organogenesis_genes_gr,
  upstream = 5000,
  downstream = 5000
)

dev_promoters <- keepSeqlevels(
  dev_promoters,
  paste0("chr", c(1:22, "X", "Y")),
  pruning.mode = "coarse"
)

export(
  dev_promoters,
  "data/Bed_exports/hg38_organogenesis_GO-0048513_promotors.bed"
)




__________________________________________

### Expressed Cardiac genes for H3K36me3 gene body enrichment
### Downloaded the rna_tissue_consensus.tsv.zip file from the Protein atlas.

heart_genes <- read_tsv(
  "data/Other_paper_data/Proteinatlas_rna_tissue_consensus.tsv/rna_tissue_consensus.tsv"
) %>%
  filter(Tissue == "heart muscle") %>%
  dplyr::rename(
    Ensembl_ID = Gene,
    heart_nTPM = nTPM
  ) %>%
  mutate(
    Expression = case_when(
      heart_nTPM >= 10 ~ "High",
      heart_nTPM >= 1  ~ "Moderate",
      heart_nTPM > 0   ~ "Low",
      TRUE             ~ "Not detected"
    )
  )

table(heart_genes$Expression)
# convert expressed genes to ensembl ids
entrez_ensembl <- AnnotationDbi::select(
  org.Hs.eg.db,
  keys = as.character(unique(expressed_ids)),
  keytype = "ENTREZID",
  columns = c("ENSEMBL", "SYMBOL")
) %>%
  as_tibble() %>%
  filter(!is.na(ENSEMBL)) %>%
  distinct(ENTREZID, ENSEMBL, .keep_all = TRUE)

###Filter out highly expressed and Moderate expressed genes in heart tissue

heart_filtered <- heart_genes %>%
  mutate(
    ENSEMBL = sub("\\..*$", "", Ensembl_ID)
  ) %>%
  filter(
    Expression %in% c( "High")
  ) %>%
  distinct(ENSEMBL, .keep_all = TRUE)

# Now make the cardiac overlap of heart tissue genes in my iPSCCM RNAseq data
heart_RNA_expressed <- entrez_ensembl %>%
  inner_join(
    heart_filtered,
    by = "ENSEMBL"
  )

# How many unique Entrez genes?
n_distinct(heart_RNA_expressed$ENTREZID)

# Expression classifications
table(heart_RNA_expressed$Expression)

threshold_summary <- tibble(
  nTPM_cutoff = c(1, 10, 25, 50, 100, 250, 500)
) %>%
  mutate(
    N_genes = purrr::map_int(
      nTPM_cutoff,
      ~ heart_RNA_expressed %>%
        filter(heart_nTPM >= .x) %>%
        pull(ENTREZID) %>%
        n_distinct()
    )
  )


threshold_summary

heart_RNA_top <- heart_RNA_expressed %>%
  filter(heart_nTPM >= 50) %>%
  distinct(ENTREZID, .keep_all = TRUE)

heart_gene_gr <- genes_gr[
  as.character(mcols(genes_gr)$name) %in% heart_RNA_top$ENTREZID]

length(heart_gene_gr)

heart_gene_gr <- keepSeqlevels(
  heart_gene_gr,
  paste0("chr", 1:22),
  pruning.mode = "coarse"
)

export(
  heart_gene_gr,
  "data/Bed_exports/Heart_high_expression_nTPM50_hg38.bed",
  format = "BED"
)
cat("Selected Entrez genes:",
    n_distinct(heart_RNA_top$ENTREZID), "\n")
