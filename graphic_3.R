library(ggplot2)


traffic_data <- data.frame(
  Year = c(1980, 1985, 1990, 1995, 2000, 2005, 2010, 2015, 2019),
  Road_Capacity = c(100, 108, 118, 129, 138, 149, 158, 166, 173),
  Traffic_Volume = c(100, 114, 132, 148, 166, 181, 188, 199, 208)
)


p3_traffic <- ggplot(traffic_data, aes(x = Year)) +
  

  geom_hline(yintercept = 100, linetype = "dotted", color = "#94A3B8", linewidth = 0.8) +
  
  
  geom_ribbon(
    aes(ymin = Road_Capacity, ymax = Traffic_Volume),
    fill = "#FFE4E6", alpha = 0.65
  ) +
  
  geom_line(aes(y = Road_Capacity, color = "Road Capacity (Urban Lane-Miles)"), linewidth = 1.6) +
  geom_point(aes(y = Road_Capacity), color = "#1D4ED8", size = 6, alpha = 0.2) +
  geom_point(aes(y = Road_Capacity, color = "Road Capacity (Urban Lane-Miles)"), size = 3.5) +
  

  geom_line(aes(y = Traffic_Volume, color = "Traffic Volume (Vehicle Miles Traveled)"), linewidth = 1.6) +
  geom_point(aes(y = Traffic_Volume), color = "#E11D48", size = 6, alpha = 0.2) +
  geom_point(aes(y = Traffic_Volume, color = "Traffic Volume (Vehicle Miles Traveled)"), size = 3.5) +
  
  
  annotate("text", x = 2019.6, y = 173, label = "+73%", color = "#1D4ED8", fontface = "bold", size = 4.2, hjust = 0) +
  annotate("text", x = 2019.6, y = 208, label = "+108%", color = "#E11D48", fontface = "bold", size = 4.2, hjust = 0) +
  
  
  scale_color_manual(
    name = NULL,
    values = c(
      "Road Capacity (Urban Lane-Miles)" = "#1D4ED8",
      "Traffic Volume (Vehicle Miles Traveled)" = "#E11D48"
    )
  ) +
  
  
  scale_x_continuous(limits = c(1979, 2023), breaks = seq(1980, 2020, 5)) +
  scale_y_continuous(limits = c(90, 220), breaks = seq(100, 220, 20)) +
  
  labs(
    title = "THE INDUCED DEMAND PARADOX: MORE ROADS, MORE TRAFFIC",
    subtitle = "Indexed growth in U.S. urban areas (1980 = 100); expanding highway lanes fuels even faster traffic growth",
    x = "Year",
    y = "Growth Index (1980 = 100)",
    caption = "Sources: U.S. Federal Highway Administration (FHWA); Duranton & Turner (2011), American Economic Review"
  ) +
  
  theme_minimal(base_size = 14) +
  theme(
    plot.background = element_rect(fill = "#F5F3EF", color = NA),
    panel.background = element_rect(fill = "#FFFFFF", color = "#CBD5E1", linewidth = 0.6),
    panel.grid.major = element_line(color = "#E2E8F0", linewidth = 0.5),
    panel.grid.minor = element_blank(),
    
    plot.title = element_text(face = "bold", size = 16, color = "#0F172A", hjust = 0.5, margin = margin(t = 10, b = 4)),
    plot.subtitle = element_text(size = 11.2, color = "#475569", hjust = 0.5, margin = margin(b = 12)),
    plot.caption = element_text(size = 9.5, color = "#475569", hjust = 0.5, margin = margin(t = 12, b = 8)),
    
    axis.title = element_text(face = "bold", size = 11.5, color = "#1E293B"),
    axis.text = element_text(color = "#334155", size = 10.5),
    axis.ticks = element_line(color = "#64748B"),
    
    legend.position = "top",
    legend.text = element_text(size = 11, face = "bold", color = "#1E293B"),
    legend.key.width = unit(1.2, "cm"),
    plot.margin = margin(15, 20, 15, 20)
  )


ggsave("slide7_induced_demand.png", plot = p3_traffic, width = 9.5, height = 6.2, dpi = 300)