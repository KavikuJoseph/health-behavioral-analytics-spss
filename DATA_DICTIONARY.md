
# Data Dictionary

## Dataset Overview

- Observations: 53
- Original variables: 8
- Period: October–November 2026
- Study design: Single-individual observational study
- Missing values in analyzed variables: 0

## Original Variables

| Variable | Description | Type | Unit |
|---|---|---|---|
| date | Observation date | Date | Date |
| sleep | Sleep duration | Scale | Hours |
| screen | Screen time | Scale | Hours |
| exercise | Physical exercise duration | Scale | Minutes |
| irr | Irritation score | Scale | Score |
| high_irritation | Observed irritation classification | Nominal | 0 or 1 |
| probability | Original predicted probability | Scale | 0 to 1 |
| predicted_class | Original model classification | Nominal | 0 or 1 |

## Derived Variables

| Variable | Description |
|---|---|
| optimized_class | Classification using the optimized threshold |
| brier_error | Squared probability prediction error |
| calibration_group | Probability calibration interval |
| dataset_split | Training or testing indicator |
| test_logit | Training model log-odds |
| test_probability | Probability from the training model |
| test_class | Classification at a 0.50 threshold |
| test_brier | Squared probability error for validation |
| testing_filter | Testing sample selection indicator |

## Classification Encoding

- 0 = Low irritation
- 1 = High irritation

## Dataset Partitioning

- Training: First 40 chronological observations.
- Testing: Remaining 13 chronological observations.
- dataset_split = 1: Training.
- dataset_split = 0: Testing.

## Observed Numerical Ranges

| Variable | Minimum | Maximum |
|---|---:|---:|
| sleep | 4.88 | 8.86 |
| screen | 2.50 | 9.30 |
| exercise | 0 | 60 |
| irr | 0 | 3.10 |
| probability | 0.0522 | 0.9241 |

## Data Privacy

The dataset contains personal health and behavioral
observations. Public distribution requires a privacy review.

## Author

Kaviku Joseph
