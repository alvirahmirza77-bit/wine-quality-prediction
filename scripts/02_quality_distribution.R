winequality.red.csv <- read.csv("data/winequality-red.csv", sep = ";")


quality_count <- table(winequality.red.csv$quality)
print(quality_count)


quality_percentage <- prop.table(quality_count) * 100
print(round(quality_percentage, 2))


winequality.red.csv$quality_category <- ifelse(
  winequality.red.csv$quality >= 7,
  "Higher Quality",
  "Lower Quality"
)

category_count <- table(winequality.red.csv$quality_category)
print(category_count)

frequency_table <- data.frame(
  Quality = names(quality_count),
  Frequency = as.vector(quality_count),
  Percentage = round(as.vector(quality_percentage), 2)
)

print(frequency_table)

write.csv(frequency_table, "results/quality_frequency_table.csv",
          row.names = FALSE)

library(ggplot2)

quality_plot <- ggplot(
  winequality.red.csv,
  aes(x = factor(quality))
) +
  geom_bar(fill = "lightpink") +
  labs(
    title = "Distribution of Wine Quality Ratings",
    x = "Wine Quality Rating",
    y = "Number of Wines"
  ) +
  theme_minimal()

print(quality_plot)



ggsave(
  "visualizations/quality_distribution_bar_chart.png",
  plot = quality_plot,
  width = 8,
  height = 5,
  dpi = 300
)
