# Patient Confidence Level Prediction

## Overview

This project develops an ordinal logistic regression model to predict patient confidence levels in healthcare services using hospital patient satisfaction indicators.

The target variable, **Customer Confidence Level**, consists of three ordered categories:

- Low
- Medium
- High

Because these categories have a natural order, ordinal logistic regression is used as the primary statistical modelling approach.

## Objective

The objective of this project is to investigate whether patient satisfaction-related factors can be used to predict the level of confidence that patients have in healthcare services.

## Research Question

Can patient satisfaction indicators such as staff behavior, doctor communication, patient experience, and survey star rating be used to predict patients' confidence levels in healthcare services?

## Variables

### Target Variable

**Customer Confidence Level**

| Category | Order |
|---|---:|
| Low | 1 |
| Medium | 2 |
| High | 3 |

### Predictor Variables

- Staff Behavior
- Doctor Communication
- Patient Experience – National Comparison
- Patient Survey Star Rating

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

The ordinal logistic regression model is:

```text
Customer Confidence Level ~
    Staff Behavior +
    Doctor Communication +
    Patient Experience National Comparison +
    Patient Survey Star Rating