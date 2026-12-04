library(ggplot2)
library(tibble)

dir.create("figuras", showWarnings = FALSE)

df_qc <- tibble(
  muestra = c("Muestra 1", "Muestra 2", "Muestra 3", "Muestra 4"),
  retencion_pct = c(94.6, 95.1, 94.4, 95.3),
  gc_pct = c(48.5, 52.4, 48.6, 48.4)
)

p_gc <- ggplot(df_qc, aes(x = muestra, y = gc_pct, fill = muestra)) +
  geom_col(show.legend = FALSE) +
  labs(
    title = "Composición GC por muestra analizada (PRJNA970848)",
    x = "Muestra",
    y = "Porcentaje GC (%)"
  ) +
  theme_minimal()

ggsave("figuras/composicion_gc_muestras.png", plot = p_gc, width = 7, height = 4.5, dpi = 300)
