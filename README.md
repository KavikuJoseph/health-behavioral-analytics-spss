
# Health and Behavioral Analytics Using IBM SPSS Statistics

## Project Overview

This project presents a comprehensive statistical and predictive analysis of personal health and behavioral patterns using IBM SPSS Statistics.

The study investigates the relationship between sleep duration, screen time, physical exercise, and irritation levels through exploratory data analysis, inferential statistics, regression modelling, machine learning evaluation, and chronological holdout validation.

## Research Objectives

- Examine behavioral factors associated with irritation.
- Evaluate relationships between sleep, screen time, exercise, and irritation.
- Develop statistical and predictive models.
- Optimize binary classification thresholds.
- Evaluate model discrimination and probability calibration.
- Assess model generalization on later observations.

## Technology Stack

- IBM SPSS Statistics
- Python (comparative statistical analysis)
- Microsoft Excel
- Git and GitHub
- Statistical Modelling
- Predictive Analytics

## Dataset Overview

## Data Source and Provenance

The primary dataset used for this SPSS analysis is
`logistic_predictions.csv`, generated during the
Python Health and Behavioral Analytics project.

The original behavioral records were collected using
the Vitals Log Health Track application, cleaned and
processed in Python, and subsequently imported into
IBM SPSS Statistics for further statistical analysis.

### Dataset Specifications

| Attribute | Details |
|---|---|
| Source file | logistic_predictions.csv |
| File format | CSV |
| Observations | 53 |
| Input variables | 8 |
| Missing values | 0 |
| Collection period | October-November 2026 |
| Source environment | Python |
| Analysis environment | IBM SPSS Statistics |
| SPSS dataset | health_analysis.sav |

### Data Processing Workflow

1. Data collection using Vitals Log Health Track.
2. Raw data export in CSV format.
3. Data cleaning and preprocessing using Python.
4. Logistic regression and probability estimation.
5. Export of logistic_predictions.csv.
6. Importation into IBM SPSS Statistics.
7. Comprehensive 15-stage statistical analysis.
8. Model evaluation and chronological validation.

### Related Projects

- [Python Analytics Project](https://github.com/KavikuJoseph/health-behavioral-analytics-python)
- [Health Track Application](https://github.com/KavikuJoseph/health-track-app)
- [Professional Portfolio](https://kavikujoseph.github.io/)

The SPSS project extends the Python analysis through
additional statistical diagnostics, probability
calibration, classification threshold optimization,
and chronological holdout validation.

- Total observations: 53
- Observation period: October–November 2026
- Missing values in analyzed variables: 0
- Data completeness: 100%
- Study design: Single-individual observational study

### Variables

| Variable | Description |
|---|---|
| date | Observation date |
| sleep | Sleep duration in hours |
| screen | Screen time in hours |
| exercise | Exercise duration in minutes |
| irr | Irritation score |
| high_irritation | Actual binary outcome |
| probability | Predicted probability |
| predicted_class | Original predicted classification |

## Statistical Methodology

The project implements 15 major analytical stages:

1. Data preparation and missing-value analysis
2. Descriptive statistics
3. Frequency distribution analysis
4. Shapiro-Wilk normality testing
5. Outlier detection
6. Pearson and Spearman correlation
7. Independent samples t-test and effect sizes
8. Multiple linear regression
9. Binary logistic regression
10. Multicollinearity diagnostics
11. Confusion matrix analysis
12. ROC-AUC and threshold optimization
13. Probability calibration and Brier score
14. Exploratory time-series analysis
15. Chronological holdout validation

## Key Statistical Findings

| Metric | Result |
|---|---:|
| Mean sleep duration | 6.8577 hours |
| Mean screen time | 5.679 hours |
| Mean exercise duration | 19.962 minutes |
| Sleep Pearson correlation | -0.687 |
| Sleep Spearman correlation | -0.701 |
| Sleep Cohen's d | 1.458 |
| Multiple linear regression R² | 0.501 |
| Adjusted R² | 0.471 |
| Logistic Nagelkerke R² | 0.447 |
| Sleep adjusted odds ratio | 0.286 |

Sleep duration demonstrated the strongest statistical association with irritation across the analytical methods.

## Multiple Linear Regression Model

Predicted irritation:

Y = 4.300 - 0.447(Sleep) + 0.040(Screen) - 0.005(Exercise)

The model explains approximately 50.1% of the observed variation in irritation scores.

## Binary Logistic Regression Model

Log-odds equation:

Z = 8.144 - 1.252(Sleep) + 0.076(Screen) - 0.008(Exercise)

Predicted probability:

P = 1 / (1 + exp(-Z))

## Classification Performance

| Metric | Original | Optimized |
|---|---:|---:|
| Classification threshold | 0.5000 | 0.2485 |
| Accuracy | 71.70% | 79.25% |
| Precision | 70.83% | 70.59% |
| Sensitivity | 68.00% | 96.00% |
| Specificity | 75.00% | 64.29% |
| F1-score | 69.39% | 81.36% |
| ROC-AUC | 0.859 | 0.859 |
| False negative rate | 32.00% | 4.00% |

Threshold optimization was performed using Youden's J statistic on the full dataset.

These results represent apparent in-sample performance.

## Probability Calibration

| Metric | Result |
|---|---:|
| Brier score | 0.1634 |
| Brier Skill Score | Approximately 34.4% |
| Expected Calibration Error | Approximately 0.074 |
| Maximum Calibration Error | 0.1773 |

## Chronological Model Validation

The dataset was partitioned chronologically into 40 training observations and 13 testing observations.

| Metric | Training | Testing |
|---|---:|---:|
| Observations | 40 | 13 |
| Accuracy | 80.00% | 53.85% |
| Precision | 77.78% | 57.14% |
| Sensitivity | 77.78% | 57.14% |
| Specificity | 81.82% | 50.00% |
| F1-score | 77.78% | 57.14% |
| ROC-AUC | Not reported | 0.690 |
| Brier score | Not reported | 0.2686 |

The validation results reveal a generalization gap of 26.15 percentage points in classification accuracy.

## Research Limitations

- Limited sample size.
- Single-individual observational dataset.
- Possible temporal dependence.
- Potential model overfitting.
- Retrospective holdout validation.
- Limited generalizability to other individuals.
- Further independent validation is required.

The predictive model is exploratory and is not intended for clinical decision-making.

## Future Improvements

- Expand the dataset.
- Implement walk-forward cross-validation.
- Evaluate regularized logistic regression.
- Compare simplified and multivariable models.
- Conduct prospective model validation.
- Investigate additional behavioral predictors.

## Skills Demonstrated

- Statistical Data Analysis
- Inferential Statistics
- Hypothesis Testing
- Regression Modelling
- Predictive Analytics
- Machine Learning Evaluation
- Probability Calibration
- Time-Series Analysis
- Model Validation
- Statistical Research and Reporting

## Data Privacy

This project involves personal behavioral and health-related observations. Only privacy-reviewed materials should be distributed publicly.

## Author

**Kaviku Joseph**

Software Engineer | Data Analyst

Python | IBM SPSS Statistics | Excel | Statistical Modelling | Machine Learning

- GitHub: https://github.com/KavikuJoseph
- Portfolio: https://kavikujoseph.github.io/

---

Developed as a statistical research and professional data analytics portfolio project.
