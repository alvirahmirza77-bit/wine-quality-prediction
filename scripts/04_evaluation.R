
# MODEL EVALUATION AND FEATURE IMPORTANCE

library(ggplot2)


# LOADING TEST PREDICTIONS

pred_data <- read.csv("results/test_predictions.csv")

head(pred_data)
str(pred_data)


# PREPARING THE DATA

pred_data <- na.omit(pred_data)

pred_data$actual <- factor(
  pred_data$actual,
  levels = c("Higher Quality", "Lower Quality")
)

pred_data$predicted <- factor(
  pred_data$predicted,
  levels = c("Higher Quality", "Lower Quality")
)

pred_data <- na.omit(pred_data)


# CONFUSION MATRIX

conf_matrix <- table(
  Actual = pred_data$actual,
  Predicted = pred_data$predicted
)

print(conf_matrix)

write.csv(conf_matrix, "results/confusion_matrix.csv")


# CALCULATING EVALUATION METRICS

TP <- conf_matrix["Higher Quality", "Higher Quality"]
TN <- conf_matrix["Lower Quality", "Lower Quality"]
FP <- conf_matrix["Lower Quality", "Higher Quality"]
FN <- conf_matrix["Higher Quality", "Lower Quality"]


# ACCURACY

accuracy <- (TP + TN) / sum(conf_matrix)
print(accuracy)


# PRECISION

precision <- TP / (TP + FP)
print(precision)


# RECALL

recall <- TP / (TP + FN)
print(recall)


# F1 SCORE

f1_score <- 2 * precision * recall / (precision + recall)
print(f1_score)


# MAJORITY CLASS BASELINE

class_frequency <- table(pred_data$actual)

baseline_accuracy <- max(class_frequency) /
  sum(class_frequency)

print(baseline_accuracy)


# SAVING EVALUATION RESULTS

evaluation_results <- data.frame(
  Metric = c("Accuracy", "Precision", "Recall",
             "F1 Score", "Baseline Accuracy"),
  Value = c(accuracy, precision, recall,
            f1_score, baseline_accuracy)
)

print(evaluation_results)

write.csv(
  evaluation_results,
  "results/evaluation_metrics.csv",
  row.names = FALSE
)


# LOADING DECISION TREE MODEL

dt_model <- readRDS("models/decision_tree_model.rds")

print(dt_model)


# FEATURE IMPORTANCE

importance <- dt_model$variable.importance

importance_data <- data.frame(
  Feature = names(importance),
  Importance = as.numeric(importance)
)

importance_data <- importance_data[
  order(importance_data$Importance, decreasing = TRUE), ]

print(importance_data)

write.csv(
  importance_data,
  "results/feature_importance.csv",
  row.names = FALSE
)


# FEATURE IMPORTANCE GRAPH

plot1 <- ggplot(
  importance_data,
  aes(x = reorder(Feature, Importance),
      y = Importance)
) +
  geom_bar(stat = "identity", fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Feature Importance in Wine Quality",
    x = "Features",
    y = "Importance"
  ) +
  theme_minimal()

print(plot1)

ggsave(
  "visualizations/feature_importance.png",
  plot = plot1,
  width = 8,
  height = 6
)
