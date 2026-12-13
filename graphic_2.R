library(ggplot2)


nodes <- data.frame(
  id = c("Z", "X", "Y"),
  label = c(
    "SUMMER HEAT (Z)\nHidden Confounder",
    "ICE CREAM SALES (X)\nVariable 1",
    "HOMICIDE RATES (Y)\nVariable 2"
  ),
  x = c(2.0, 1.0, 3.0),
  y = c(2.2, 1.0, 1.0),
  fill_col = c("#FEF3C7", "#DBEAFE", "#FFE4E6"),
  border_col = c("#D97706", "#1D4ED8", "#E11D48"),
  text_col = c("#92400E", "#1E3A8A", "#9F1239")
)


edges <- data.frame(
  x_start = c(1.82, 2.18),
  y_start = c(1.98, 1.98),
  x_end   = c(1.18, 2.82),
  y_end   = c(1.22, 1.22),
  edge_label = c("Increases\ndemand", "Increases\nsocial friction")
)


p2_dag <- ggplot() +
  
  annotate(
    "segment",
    x = 1.45, y = 1.0, xend = 2.55, yend = 1.0,
    linetype = "dashed", color = "#94A3B8", linewidth = 1.1
  ) +
  annotate(
    "label",
    x = 2.0, y = 1.0,
    label = "Spurious Correlation\n(No Causal Link)",
    size = 3.6, fontface = "bold", color = "#475569",
    fill = "#F8FAFC", label.padding = unit(0.4, "lines")
  ) +
  
 geom_segment(
    data = edges,
    aes(x = x_start, y = y_start, xend = x_end, yend = y_end),
    arrow = arrow(length = unit(0.35, "cm"), type = "closed"),
    color = "#D97706", linewidth = 1.5
  ) +
  
 
  geom_label(
    data = edges,
    aes(x = (x_start + x_end)/2 + c(-0.18, 0.18), y = (y_start + y_end)/2 + 0.05, label = edge_label),
    size = 3.5, fontface = "italic", color = "#78350F",
    fill = "#FFFBEB", label.size = 0.2
  ) +
  

  geom_label(
    data = nodes,
    aes(x = x, y = y, label = label, fill = fill_col, color = text_col),
    size = 4.3, fontface = "bold",
    label.padding = unit(0.85, "lines"),
    label.r = unit(0.3, "lines"),
    label.size = 1.2
  ) +
  
  scale_fill_identity() +
  scale_color_identity() +
  
  xlim(0.4, 3.6) +
  ylim(0.65, 2.55) +
  
  labs(
    title = "THE THIRD VARIABLE PROBLEM: CONFOUNDING DAG",
    subtitle = "Summer heat independently drives both variables, creating a statistical illusion",
    caption = "Framework: Judea Pearl Structural Causal Models (DAG)"
  ) +
  
  theme_void(base_size = 14) +
  theme(
    plot.background = element_rect(fill = "#F5F3EF", color = NA),
    panel.background = element_rect(fill = "#FFFFFF", color = "#CBD5E1", linewidth = 0.6),
    plot.title = element_text(face = "bold", size = 16, color = "#0F172A", hjust = 0.5, margin = margin(t = 12, b = 4)),
    plot.subtitle = element_text(size = 11.5, color = "#475569", hjust = 0.5, margin = margin(b = 14)),
    plot.caption = element_text(size = 9.5, color = "#475569", hjust = 0.5, margin = margin(t = 12, b = 10)),
    plot.margin = margin(15, 20, 15, 20)
  )


ggsave("slide4_dag_chart.png", plot = p2_dag, width = 9.0, height = 6.0, dpi = 300)