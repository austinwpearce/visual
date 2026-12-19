library(ggplot2)
# Uses the IBM Plex fonts installed on this machine (https://fonts.google.com/?query=IBM+Plex).
# System fonts need a ragg device: ggsave(device = ragg::agg_png), or
# knitr::opts_chunk$set(dev = "ragg_png") in Quarto.

# My own ggplot2 theme
theme_gc <- function(modern = TRUE, fill_gray = TRUE){
  if (modern == TRUE) {
    custom_font <- c("IBM Plex Sans Condensed") 
  } else {
    custom_font <- c("IBM Plex Serif")
  }
  ggplot2::theme_minimal(
    base_size = 9,
    base_line_size = 18 / 22,
    base_rect_size = 18 / 22,
    base_family = custom_font) +
    ggplot2::theme(
      plot.background = element_rect(
        fill = if_else(fill_gray == TRUE, "#f1f1f1", "#ffffff"),
        color = "#f1f1f1"),
      plot.margin = margin(t = 5, r = 5, b = 5, l = 5, unit = "pt"),
      panel.grid = element_line(color = "#f7f7f7"),
      panel.spacing = unit(2, "lines"),
      panel.border = element_blank(),
      axis.line = element_blank(),
      axis.ticks = element_blank(),
      axis.title.y = element_text(
        hjust = 0.5,
        margin = margin(t = 0, r = 10, b = 0, l = 0, unit = "pt")),
      axis.title.x = element_text(
        hjust = 0,
        margin = margin(t = 10, r = 0, b = 0, l = 0, unit = "pt")),
      legend.title.align = 0,
      legend.key.height = unit(x = 5, units = "mm"),
      legend.key.width = unit(x = 1, units = "cm"),
      legend.position = c(1, 0.5),
      legend.justification = c(1, 0.5)
    )
}
