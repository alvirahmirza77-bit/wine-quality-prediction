# Run from the folder containing the RStudio project.
for (folder in c("results", "models", "visualizations")) {
  dir.create(folder, showWarnings = FALSE)
}

# ==========================================
# WINE QUALITY ANALYSIS
# FINAL GROUP PROJECT
# ==========================================

# GROUP MEMBERS:
# Alvirah
# Samanvitha
# Lasya
# Navadeep


# SECTION 1: ALVIRAH
# Data Preprocessing, Statistics and Visualizations

source("scripts/01_preprocessing_statistics.R")


# SECTION 2: SAMANVITHA
# Quality Distribution Analysis

source("scripts/02_quality_distribution.R")


# SECTION 3: LASYA
# Correlation Analysis and Decision Tree

source("scripts/03_correlation_and_model.R")


# SECTION 4: NAVADEEP
# Model Evaluation and Feature Importance

source("scripts/04_evaluation.R")


# PROJECT COMPLETED

cat("\n====================================\n")
cat("WINE QUALITY ANALYSIS COMPLETED!\n")
cat("====================================\n")
