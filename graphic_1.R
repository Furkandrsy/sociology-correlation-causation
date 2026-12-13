
library(ggplot2)
library(ggrepel)


ice_crime_data <- data.frame(
  Month = toupper(month.abb),
  Ice_Cream_Index = c(73.5, 79.5, 87.5, 93.8, 96.5, 102.6, 109.0, 107.4, 108.9, 113.0, 118.8, 126.9),
  Homicides       = c(1335, 1275, 1390, 1380, 1470, 1705, 1765, 1870, 1615, 1655, 1710, 1730),
  Avg_Temp_C      = c(0.5, 2.0, 8.5, 11.5, 14.0, 22.0, 24.5, 24.0, 19.0, 16.5, 11.0, 1.5)
)

p_clean <- ggplot(ice_crime_data, aes(x = Ice_Cream_Index, y = Homicides)) +
  
  geom_smooth(
    method = "lm", se = TRUE,
    color = "#64748B", fill = "#CBD5E1",
    linetype = "dashed", linewidth = 1, alpha = 0.45
  ) +
  
 
  geom_point(aes(color = Avg_Temp_C), size = 9, alpha = 0.25) +
  geom_point(aes(color = Avg_Temp_C), size = 5) +
  
 
  geom_text_repel(
    aes(label = Month),
    size = 4.2,
    fontface = "bold",
    color = "#1E293B",
    box.padding = 0.55,
    point.padding = 0.45,
    segment.color = "#94A3B8",
    segment.size = 0.45
  ) +

  scale_color_gradient2(
    low = "#1D4ED8",
    mid = "#F59E0B",
    high = "#E11D48",
    midpoint = 12,
    limits = c(0, 25),
    breaks = c(0, 12, 25),
    labels = c("0°C", "12°C", "25°C"),
    name = "Hidden Confounder: Average Monthly Temperature (°C)",
    guide = guide_colorbar(
      title.position = "top",
      title.hjust = 0.5,
      barwidth = unit(14, "cm"),
      barheight = unit(0.35, "cm"),
      ticks.colour = "#1E293B"
    )
  ) +
  
  scale_x_continuous(limits = c(70, 130), breaks = seq(70, 130, 10)) +
  scale_y_continuous(limits = c(1200, 2000), breaks = seq(1200, 2000, 100), labels = scales::comma) +
  
  labs(
    title = "THE ILLUSION OF CAUSATION: ICE CREAM VS. HOMICIDES",
    subtitle = "Monthly U.S. data reveals a striking statistical lockstep driven entirely by seasonal summer heat",
    x = "Ice Cream Production Index (FRED, 2012 = 100)",
    y = "Monthly Homicides (CDC WONDER)",
    caption = "Sources: U.S. Federal Reserve Economic Data (FRED Index IPN31152N), CDC WONDER Mortality Data, NOAA Climatology"
  ) +
  
  theme_minimal(base_size = 14) +
  theme(
    plot.background = element_rect(fill = "#F5F3EF", color = NA),
    panel.background = element_rect(fill = "#FFFFFF", color = "#CBD5E1", linewidth = 0.6),
    panel.grid.major = element_line(color = "#E2E8F0", linewidth = 0.5),
    panel.grid.minor = element_blank(),
    
    plot.title = element_text(face = "bold", size = 16.5, color = "#0F172A", hjust = 0.5, margin = margin(t = 10, b = 4)),
    plot.subtitle = element_text(size = 11.5, color = "#475569", hjust = 0.5, margin = margin(b = 14)),
    plot.caption = element_text(size = 9.5, color = "#475569", hjust = 0.5, margin = margin(t = 12, b = 8)),
    
    axis.title = element_text(face = "bold", size = 11.5, color = "#1E293B"),
    axis.text = element_text(color = "#334155", size = 10.5),
    axis.ticks = element_line(color = "#64748B"),
    
    legend.position = "top",
    legend.title = element_text(size = 11, face = "bold", color = "#1E293B", margin = margin(b = 4)),
    legend.text = element_text(size = 10, face = "bold", color = "#1E293B"),
    plot.margin = margin(15, 20, 15, 20)
  )

print(p_clean)

ggsave("slide2_clean_chart.png", plot = p_clean, width = 9.
       
       ggsave("slide2_clean_chart.png", plot = p_clean, width = 9.5, height = 6.5, dpi = 300)
       
       dev.off()
       ggsave("slide2_clean_chart.png", plot = p_clean, width = 9.5, height = 6.5, dpi = 300)
       