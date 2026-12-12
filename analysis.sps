
* ============================================================.
* HEALTH AND BEHAVIORAL ANALYTICS USING SPSS.
* Author: Kaviku Joseph.
* Project: Statistical Modelling and Predictive Analytics.
* Dataset: 53 observations.
* ============================================================.

* STAGE 1: DATA PREPARATION.
* Open the original dataset before running this syntax.

FILTER OFF.
USE ALL.
WEIGHT OFF.
SPLIT FILE OFF.
SORT CASES BY date (A).
EXECUTE.

VALUE LABELS high_irritation
  0 'Low irritation'
  1 'High irritation'.

VALUE LABELS predicted_class
  0 'Predicted Low'
  1 'Predicted High'.

FREQUENCIES VARIABLES=sleep screen exercise irr
  high_irritation probability predicted_class
  /FORMAT=NOTABLE.

* STAGE 2: DESCRIPTIVE STATISTICS.

DESCRIPTIVES VARIABLES=sleep screen exercise irr probability
  /STATISTICS=MEAN STDDEV VARIANCE RANGE MIN MAX
  SEMEAN SKEWNESS KURTOSIS.

* STAGE 3: FREQUENCY DISTRIBUTION.

FREQUENCIES VARIABLES=high_irritation predicted_class
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

* STAGES 4 AND 5: NORMALITY AND OUTLIER DETECTION.

EXAMINE VARIABLES=sleep screen exercise irr
  /PLOT=BOXPLOT HISTOGRAM NPPLOT
  /COMPARE=VARIABLES
  /STATISTICS=DESCRIPTIVES
  /CINTERVAL=95
  /MISSING=LISTWISE.

* STAGE 6: CORRELATION ANALYSIS.

CORRELATIONS
  /VARIABLES=sleep screen exercise irr
  /PRINT=TWOTAIL NOSIG
  /MISSING=PAIRWISE.

NONPAR CORR
  /VARIABLES=sleep screen exercise irr
  /PRINT=SPEARMAN TWOTAIL NOSIG
  /MISSING=PAIRWISE.

* STAGE 7: INDEPENDENT SAMPLES T-TEST.

T-TEST GROUPS=high_irritation(0 1)
  /VARIABLES=sleep screen exercise
  /CRITERIA=CI(.95)
  /MISSING=ANALYSIS.

* STAGE 8: MULTIPLE LINEAR REGRESSION.
* Includes Stage 10 multicollinearity diagnostics.

REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CI(95)
  /DEPENDENT irr
  /METHOD=ENTER sleep screen exercise
  /RESIDUALS DURBIN HISTOGRAM(ZRESID) NORMPROB(ZRESID)
  /SCATTERPLOT=(*ZRESID,*ZPRED)
  /CASEWISE PLOT(ZRESID) OUTLIERS(3).

* STAGE 9: BINARY LOGISTIC REGRESSION.

LOGISTIC REGRESSION VARIABLES high_irritation
  /METHOD=ENTER sleep screen exercise
  /PRINT=GOODFIT CI(95)
  /CRITERIA=ITERATE(20) CUT(.5)
  /CLASSPLOT.

* STAGE 10: MULTICOLLINEARITY.
* VIF and tolerance are produced in Stage 8.

* STAGE 11: CONFUSION MATRIX.
* Evaluate original Python-generated classifications.

CROSSTABS
  /TABLES=high_irritation BY predicted_class
  /STATISTICS=CHISQ KAPPA
  /CELLS=COUNT EXPECTED ROW COLUMN TOTAL.

* STAGE 12: ROC CURVE AND THRESHOLD OPTIMIZATION.

ROC probability BY high_irritation (1)
  /PLOT=CURVE(REFERENCE)
  /PRINT=SE COORDINATES
  /CRITERIA=CUTOFF(INCLUDE) TESTPOS(LARGE)
  DISTRIBUTION(FREE) CI(95)
  /MISSING=EXCLUDE.

* Reproduce the exploratory full-dataset threshold.
* This threshold must not be treated as independently validated.

COMPUTE optimized_class =
  (probability >= 0.2484557714).

VALUE LABELS optimized_class
  0 'Predicted Low'
  1 'Predicted High'.

EXECUTE.

CROSSTABS
  /TABLES=high_irritation BY optimized_class
  /STATISTICS=CHISQ KAPPA
  /CELLS=COUNT EXPECTED ROW COLUMN TOTAL.

* STAGE 13: PROBABILITY CALIBRATION AND BRIER SCORE.

COMPUTE brier_error =
  (probability - high_irritation)**2.

COMPUTE calibration_group =
  MIN(5, TRUNC(probability * 5) + 1).

EXECUTE.

DESCRIPTIVES VARIABLES=brier_error
  /STATISTICS=MEAN STDDEV MIN MAX.

MEANS TABLES=probability high_irritation
  BY calibration_group
  /CELLS=MEAN COUNT STDDEV.

* STAGE 14: EXPLORATORY TIME-SERIES ANALYSIS.
* Lags represent recorded observations, not calendar days.

SORT CASES BY date (A).

TSPLOT VARIABLES=sleep screen exercise irr.

ACF VARIABLES=sleep screen exercise irr
  /MXAUTO=7
  /PACF.

* STAGE 15: CHRONOLOGICAL HOLDOUT VALIDATION.
* First 40 observations for training.
* Remaining 13 observations for testing.

COMPUTE dataset_split=($CASENUM <= 40).

VALUE LABELS dataset_split
  0 'Testing'
  1 'Training'.

EXECUTE.

FILTER BY dataset_split.

LOGISTIC REGRESSION VARIABLES high_irritation
  /METHOD=ENTER sleep screen exercise
  /PRINT=GOODFIT CI(95)
  /CRITERIA=ITERATE(20) CUT(.5).

FILTER OFF.
USE ALL.
EXECUTE.

* Reproduce the reported holdout predictions.
* Coefficients are rounded estimates from the training model.
* Re-estimate and update coefficients for any changed dataset.

COMPUTE test_logit =
  9.111 - 1.540*sleep
  + 0.157*screen + 0.011*exercise.

COMPUTE test_probability =
  1 / (1 + EXP(-test_logit)).

COMPUTE test_class =
  (test_probability >= 0.50).

COMPUTE test_brier =
  (test_probability - high_irritation)**2.

COMPUTE testing_filter=(dataset_split=0).
EXECUTE.

FILTER BY testing_filter.

CROSSTABS
  /TABLES=high_irritation BY test_class
  /STATISTICS=CHISQ KAPPA
  /CELLS=COUNT EXPECTED ROW COLUMN.

ROC test_probability BY high_irritation (1)
  /PLOT=CURVE(REFERENCE)
  /PRINT=SE COORDINATES
  /CRITERIA=CUTOFF(INCLUDE) TESTPOS(LARGE)
  DISTRIBUTION(FREE) CI(95).

DESCRIPTIVES VARIABLES=test_brier
  /STATISTICS=MEAN STDDEV MIN MAX.

* Restore all observations.

FILTER OFF.
USE ALL.
EXECUTE.

* ============================================================.
* END OF ANALYSIS.
* Exploratory research - not a clinical prediction system.
* ============================================================.
