# Predicting red wine quality with R

Can 11 chemical measurements identify wines rated 7 or higher? A decision tree correctly flagged **25 of 44** higher-rated wines in a test set of 321. It missed 19, so using it as a screening tool would overlook roughly two in five higher-rated wines.

## Findings

Across 1,599 red wines, alcohol had the strongest positive Pearson correlation with the numerical quality score (r = 0.476). Volatile acidity had the strongest negative correlation (r = −0.391). These associations do not establish causality.

![Pearson correlations among wine measurements and quality](visualizations/correlation_heatmap.png)

## Evaluation

The model excludes the original quality score from its inputs. A stratified split with seed 123 allocated 1,278 rows to training and 321 to testing. Scores of 7 or higher form the positive class.

| Actual class | Predicted higher | Predicted lower |
|---|---:|---:|
| Higher | 25 | 19 |
| Lower | 16 | 261 |

The tree classified 286 wines correctly versus 277 for always predicting the lower class. Accuracy rose from **86.29% to 89.10%**, a gain of 2.80 percentage points using unrounded values. Precision was 60.98%, recall 56.82% and F1 58.82%.

**Limitation.** The original analysis retained 240 repeated rows beyond their first occurrence. Identical records may appear on both sides of the split, which could inflate performance. A follow-up should group identical measurements before splitting and compare recall across repeated validation folds.

[Predictions](results/test_predictions.csv) · [Metrics](results/evaluation_metrics.csv) · [Tree](visualizations/decision_tree.png) · [Feature importance](visualizations/feature_importance.png)

## Run in RStudio

Open Wine_Quality_Analysis.Rproj in a fresh session. Install the dependencies once.

```r
install.packages(c("dplyr", "ggplot2", "rpart", "rpart.plot"))
```

Run from the project root.

```r
source("Final_Wine_Quality_Analysis.R")
```

The main script runs the four numbered scripts in order. It reads data/winequality-red.csv and regenerates data/wine_clean.csv, the tables in results/, figures in visualizations/ and the fitted tree in models/. Running it overwrites the included outputs from the original analysis.

## Team contributions

| Contributor | Work |
|---|---|
| Alvirah | Preprocessing, descriptive statistics and visualisations |
| Samanvitha | Quality distribution |
| Lasya | Correlation analysis and decision tree |
| Navadeep | Model evaluation and feature importance |

## Data

P. Cortez, A. Cerdeira, F. Almeida, T. Matos and J. Reis (2009). [Wine Quality](https://doi.org/10.24432/C56S3T), UCI Machine Learning Repository, red wine subset. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The processed CSV adds a binary quality category and uses comma separators.
