# Patient Confidence Level Prediction

## Overview

This project develops an **Ordinal Logistic Regression** model to predict patient confidence levels in healthcare services using hospital patient satisfaction indicators.

The target variable, **Customer Confidence Level**, consists of three ordered categories:

* Low
* Medium
* High

Because these categories have a natural order, ordinal logistic regression is used as the primary statistical modelling approach.

## Objective

The objective of this project is to investigate whether patient satisfaction-related factors can be used to predict the level of confidence that patients have in healthcare services.

## Research Question

**Can patient satisfaction indicators such as staff behavior, doctor communication, patient experience, and survey star rating be used to predict patients' confidence levels in healthcare services?**

## Variables

### Target Variable

**Customer Confidence Level**

| Category | Order |
| -------- | ----: |
| Low      |     1 |
| Medium   |     2 |
| High     |     3 |

### Predictor Variables

* **Staff Behavior**
* **Doctor Communication**
* **Patient Experience – National Comparison**
* **Patient Survey Star Rating**

## Methodology

The analysis follows these steps:

1. Load the hospital patient satisfaction dataset.
2. Select the variables relevant to the analysis.
3. Remove missing observations.
4. Remove observations containing `"Not Available"`.
5. Convert categorical variables into factors.
6. Define Customer Confidence Level as an ordered factor.
7. Examine the class distribution.
8. Split the data into training and testing sets.
9. Fit an ordinal logistic regression model.
10. Examine model coefficients and statistical significance.
11. Generate predictions on the test dataset.
12. Evaluate the model using a confusion matrix and classification accuracy.
13. Generate predicted probabilities.
14. Visualize actual and predicted confidence-level distributions.

## Statistical Model

The ordinal logistic regression model is defined as:

```text
Customer Confidence Level ~
    Staff Behavior +
    Doctor Communication +
    Patient Experience National Comparison +
    Patient Survey Star Rating
```

The response variable follows the ordered structure:

```text
Low < Medium < High
```

This ordering is important because ordinal logistic regression takes the ranked nature of the response variable into account.

## Data Preprocessing

The following preprocessing steps were performed:

* Removal of missing observations
* Removal of `"Not Available"` values
* Conversion of categorical variables to factors
* Conversion of Customer Confidence Level to an ordered factor
* 80/20 training and testing split
* Fixed random seed (`123`) for reproducibility

## Model Evaluation

The model is evaluated using:

* Confusion matrix
* Classification accuracy
* Predicted class probabilities
* Model coefficient estimates
* Standard errors
* t-values
* p-values

## Results

The analysis generates the following outputs:

### Confidence Distribution

The distribution of the observed patient confidence levels is saved as:

`results/confidence_distribution.png`

### Predicted Confidence Distribution

The distribution of confidence levels predicted by the ordinal logistic regression model is saved as:

`results/predicted_confidence_distribution.png`

### Confusion Matrix

The model's classification performance is represented by:

`results/confusion_matrix.png`

### Statistical Model Results

The estimated model coefficients, standard errors, t-values, and p-values are saved in:

`results/model_results.csv`

## Project Structure

```text
patient-confidence-level-prediction/
│
├── data/
│   └── README.md
│
├── results/
│   ├── confidence_distribution.png
│   ├── confusion_matrix.png
│   ├── model_results.csv
│   └── predicted_confidence_distribution.png
│
├── scripts/
│   └── Ordinal_Logistic_Regression.R
│
├── presentation/
│   └── Patient_Confidence_Presentation_Final.pptx
│
├── .gitignore
└── README.md
```

## Technologies

* **R**
* **MASS**
* **Ordinal Logistic Regression**
* **Statistical Modelling**
* **Data Cleaning**
* **Classification**
* **Data Visualization**

## Reproducibility

### Requirements

* R 4.x
* MASS package

Install the required package in R:

```r
install.packages("MASS")
```

### Dataset

The original CSV dataset is **not included in this repository** because the file is approximately 191 MB and exceeds GitHub's standard individual file size limit.

To reproduce the analysis, obtain the dataset from its original source and place it inside the `data/` directory with the following filename:

```text
cms_hospital_patient_satisfaction_2016_redesigned_v2.csv
```

The R script expects the dataset at:

```text
data/cms_hospital_patient_satisfaction_2016_redesigned_v2.csv
```

### Running the Analysis

From the project root, run:

```bash
Rscript scripts/Ordinal_Logistic_Regression.R
```

The analysis will generate the output files inside the `results/` directory.

## Academic Context

This project was developed as part of statistical modelling coursework and demonstrates the application of ordinal logistic regression to healthcare patient-satisfaction data.

## Author

**Scar**

BSc (Hons) Data Science
