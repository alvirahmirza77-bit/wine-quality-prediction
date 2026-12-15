#CORRELATION ANALYSIS USING DECISION TRESS

library(ggplot2)
library(rpart)
library(rpart.plot)

data <- read.csv("data/wine_clean.csv")

head(data)
str(data)

# QUALITY CATEGORIES (7=< IS HIGHER QUALITY)
data$quality_category <- ifelse(
  data$quality >= 7,
  "Higher Quality",
  "Lower Quality"
)

data$quality_category <- factor(
  data$quality_category,
  levels = c("Lower Quality", "Higher Quality")
)

print(table(data$quality_category))

# ALCOHOL CATEGORIES (12=< IS HIGH ALCOHOL)
data$alcohol_category <- ifelse(
  data$alcohol > 12,
  "High Alcohol",
  "Normal Alcohol"
)

print(table(data$alcohol_category))

#WINES WITH ALCOHOL CONTENT > 12
high_alcohol_wines <- data[
  data$alcohol > 12,
]

print(head(high_alcohol_wines))

#CHEMICAL PROPERTIES AND QUALITY
numeric_data <- data[, c(
  "fixed.acidity",
  "volatile.acidity",
  "citric.acid",
  "residual.sugar",
  "chlorides",
  "free.sulfur.dioxide",
  "total.sulfur.dioxide",
  "density",
  "pH",
  "sulphates",
  "alcohol",
  "quality"
)]

print(head(numeric_data))

# PEARSON CORREALTION MATRIX
correlation_matrix <- cor(
  numeric_data,
  method = "pearson"
)

print(correlation_matrix)

write.csv(
  correlation_matrix,
  "results/correlation_matrix.csv"
)

#CORREALTIONS WITH WINE QUALITY
quality_correlation <- correlation_matrix[, "quality"]

quality_correlation <- quality_correlation[
  names(quality_correlation) != "quality"
]

print(sort(quality_correlation, decreasing = TRUE))

write.csv(
  data.frame(
    Property=names(quality_correlation),
    Correlation=as.numeric(quality_correlation)
  ),
  "results/quality_correlations.csv",
  row.names=FALSE
)

#CORRELATION HEATMAP DATA
correlation_df <- as.data.frame(
  as.table(correlation_matrix)
)

colnames(correlation_df) <- c(
  "Variable1",
  "Variable2",
  "Correlation"
)

heatmap_plot <- ggplot(
  correlation_df,
  aes(x = Variable1, y = Variable2, fill = Correlation)
) +
  geom_tile(color = "white") +
  scale_fill_gradient2(
    low = "blue",
    mid = "white",
    high = "red",
    midpoint = 0
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  ) +
  labs(
    title = "Correlation Heatmap of Wine Properties",
    x = "Wine Properties",
    y = "Wine Properties",
    fill = "Correlation"
  )

print(heatmap_plot)

ggsave(
  "visualizations/correlation_heatmap.png",
  plot = heatmap_plot,
  width = 10,
  height = 8,
  dpi = 300
)

#DECISION TREE MODELS 

feature_columns <- setdiff(
  names(numeric_data),
  "quality"
)

model_data <- data[, c(
  feature_columns,
  "quality_category"
)]

model_data$quality_category <- factor(
  model_data$quality_category,
  levels = c("Lower Quality", "Higher Quality")
)

print(colSums(is.na(model_data)))


# SPLITING INTO TRAINITNG AND TESTING DATA
# 80% TRAINING, 20% TESTING

set.seed(123)

train_indices <- unlist(
  lapply(
    split(
      seq_len(nrow(model_data)),
      model_data$quality_category
    ),
    function(x) {
      sample(x, floor(0.8 * length(x)))
    }
  ),
  use.names = FALSE
)

train_data <- model_data[train_indices, ]
test_data <- model_data[-train_indices, ]

print(dim(train_data))
print(dim(test_data))


#TRAIN DECISION TREE MODEL

decision_tree_model <- rpart(
  quality_category ~ .,
  data = train_data,
  method = "class"
)

print(decision_tree_model)


#GENERATING PREDICTIONS

predictions <- predict(
  decision_tree_model,
  newdata = test_data,
  type = "class"
)

#ACTUAL VS PREDICTED VALUES


test_predictions <- data.frame(
  actual = test_data$quality_category,
  predicted = predictions
)

print(head(test_predictions))


#VISUALZING DECISION TREE

rpart.plot(
  decision_tree_model,
  main = "Decision Tree for Wine Quality"
)

png(
  "visualizations/decision_tree.png",
  width = 1200,
  height = 900
)

rpart.plot(
  decision_tree_model,
  main = "Decision Tree for Wine Quality"
)

dev.off()

saveRDS(
  decision_tree_model,
  "models/decision_tree_model.rds"
)

write.csv(
  test_predictions,
  "results/test_predictions.csv",
  row.names = FALSE
)

print(file.exists("visualizations/correlation_heatmap.png"))
print(file.exists("visualizations/decision_tree.png"))
print(file.exists("models/decision_tree_model.rds"))
print(file.exists("results/test_predictions.csv"))
