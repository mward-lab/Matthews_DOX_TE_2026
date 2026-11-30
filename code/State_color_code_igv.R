### lengend for IGV


library(dplyr)
library(readr)
library(stringr)
library(ggplot2)
model_dir <- paste0(
  "C:/Users/renee/Other_projects_data/DXR_data/",
  "TACC_models/Chrom_model_16states_final/"
)

dense_file <- file.path(model_dir, "24T_VEH_16_dense.bed")


chromhmm_dense <- read_tsv( dense_file,  comment = "track",
  col_names = c("chrom","start","end","state","score","strand", "thickStart",
    "thickEnd",  "itemRgb"),show_col_types = FALSE)

state_color_key <- chromhmm_dense %>%
  dplyr::select(state, itemRgb) %>%
  dplyr::distinct() %>%
  dplyr::mutate(
    state = as.integer(state),
    hex_color = vapply(stringr::str_split(itemRgb, ","),
      function(x) {
        x <- as.numeric(x)

        grDevices::rgb(
          red = x[1],
          green = x[2],
          blue = x[3],
          maxColorValue = 255 )
      },  character(1))) %>%
  dplyr::arrange(state)


state_colors <- setNames(
  state_color_key$hex_color,
  state_color_key$state
)

state_colors_E <- setNames(
  state_color_key$hex_color,
  paste0("E", state_color_key$state)
)
States_anno <- data.frame("State"=c(paste0("E",1:16)),
                          "Name"=c("Heterochromatin_1",
                                   "Quiescent_Low_Coverage",
                                   "Repressed_Heterochromatin",
                                   "Repressed_ZFP_genes",
                                   "Strong_Polycomb_Repressed",
                                   "Bivalent_Enhancer",
                                   "Heterochromatin_2",
                                   "Polycomb_Repressed",
                                   "Weak_Genic_Enhancer",
                                   "Bivalent_Poised_TSS",
                                   "Active_Enhancer",
                                   "Strong_Genic_Enhancer",
                                   "Active_TSS",
                                   "Very_Weak_Transcription",
                                   "Genic_Strong_Transcription",
                                   "Genic_Weak_Transcription"), "recode"=c("N","P","M","L","J","I","O","K","G","H","E","F","A","D","B","C")) %>%
  mutate(recode=factor(recode,levels=c("A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P")))

state_color_key <- state_color_key %>%
  mutate(
    State = paste0("E", state)
  )

States_anno_colors <- States_anno %>%
  left_join(
    state_color_key %>%
      dplyr::select(State, itemRgb, hex_color),
    by = "State"
  ) %>%
  arrange(recode)

state_colors_by_name <- setNames(
  States_anno_colors$hex_color,
  States_anno_colors$Name
)

scale_fill_manual(
  values = state_colors_by_name,
  breaks = States_anno_colors$Name,
  labels = States_anno_colors$Name,
  name = "ChromHMM state",
  na.value = "grey80"
)

state_labels_by_name <- setNames(
  paste0(States_anno_colors$State,
    ": ", stringr::str_replace_all(States_anno_colors$Name,"_"," ")),
  States_anno_colors$Name)
dummy_legend_plot <- States_anno_colors %>%
  mutate(
    Name = factor(
      Name,
      levels = States_anno_colors$Name
    )
  ) %>%
  ggplot(aes(x = 1, y = 1, fill = Name)) +
  geom_tile() +
  scale_fill_manual(
    values = state_colors_by_name,
    breaks = States_anno_colors$Name,
    labels = state_labels_by_name,
    name = "ChromHMM state",
    drop = FALSE
  ) +
  guides(
    fill = guide_legend(
      ncol = 1,
      override.aes = list(
        color = "black",
        linewidth = 0.3
      )
    )
  ) +
  theme_void() +
  theme(
    legend.position = "right"
  )


dummy_legend_plot


ggsave(
  "data/Other_paper_data/dummy_legend_plot.svg",
  plot = dummy_legend_plot,
  device = "svg",
  width = 10,
  height = 6
)
