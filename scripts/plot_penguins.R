#!/usr/bin/env Rscript
# Script: scripts/plot_penguins.R
# Generates a polished penguins graphic using tidyverse and palmerpenguins

if (!requireNamespace("tidyverse", quietly = TRUE)) {
  install.packages("tidyverse", repos = "https://cloud.r-project.org")
}
if (!requireNamespace("palmerpenguins", quietly = TRUE)) {
  install.packages("palmerpenguins", repos = "https://cloud.r-project.org")
}

library(tidyverse)
library(palmerpenguins)

outdir <- "outputs"
if (!dir.exists(outdir)) dir.create(outdir, recursive = TRUE)

dat <- penguins %>%
  drop_na(bill_length_mm, bill_depth_mm, body_mass_g, species, island)

p <- dat %>%
  ggplot(aes(x = bill_length_mm, y = bill_depth_mm,
             color = species, size = body_mass_g, shape = sex)) +
  geom_jitter(alpha = 0.85, width = 0.15, height = 0.1, stroke = 0.2) +
  scale_size(range = c(2, 8), name = "Body mass (g)") +
  scale_color_manual(values = c("Adelie" = "#2b8cbe", "Chinstrap" = "#f03b20", "Gentoo" = "#7b3294")) +
  facet_wrap(~ island) +
  labs(
    title = "Palmer Penguins — bill dimensions & body mass",
    subtitle = "Bill length vs bill depth, sized by body mass; facets show island",
    x = "Bill length (mm)",
    y = "Bill depth (mm)",
    caption = "Data: palmerpenguins | Visualization: tidyverse"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold", size = 20),
    plot.subtitle = element_text(size = 12, margin = margin(b = 8)),
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank(),
    strip.text = element_text(face = "bold")
  )

outfile <- file.path(outdir, "penguins_plot.png")
ggsave(outfile, p, width = 11, height = 6.5, dpi = 300)
message("Saved plot to: ", outfile)
