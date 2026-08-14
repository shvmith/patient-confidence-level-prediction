# 1. Load package
library(MASS)

# 2. Read dataset
data <- read.csv(
  "data/cms_hospital_patient_satisfaction_2016_redesigned_v2.csv",
  stringsAsFactors = FALSE
)

# 3. Check column names
print(names(data))

# 4. Select relevant columns
model_data <- data[, c(
  "Customer.Confidence.Level",
  "Staff.Behavior",
  "Doctor.Communication",
  "Patient.experience.national.comparison",
  "Patient.Survey.Star.Rating"
)]

# 5. Remove missing values
model_data <- na.omit(model_data)

# 6. Remove unusable values
model_data <- model_data[model_data$Customer.Confidence.Level != "Not Available", ]
model_data <- model_data[model_data$Staff.Behavior != "Not Available", ]
model_data <- model_data[model_data$Doctor.Communication != "Not Available", ]
model_data <- model_data[model_data$Patient.experience.national.comparison != "Not Available", ]
model_data <- model_data[model_data$Patient.Survey.Star.Rating != "Not Available", ]

# 7. Convert variables to factors
model_data$Customer.Confidence.Level <- factor(
  model_data$Customer.Confidence.Level,
  levels = c("Low", "Medium", "High"),
  ordered = TRUE
)

model_data$Staff.Behavior <- as.factor(model_data$Staff.Behavior)
model_data$Doctor.Communication <- as.factor(model_data$Doctor.Communication)
model_data$Patient.experience.national.comparison <- as.factor(model_data$Patient.experience.national.comparison)
model_data$Patient.Survey.Star.Rating <- as.factor(model_data$Patient.Survey.Star.Rating)

# 8. Check class distribution
cat("\nClass distribution:\n")
print(table(model_data$Customer.Confidence.Level))
print(prop.table(table(model_data$Customer.Confidence.Level)))

# 9. Train-test split
set.seed(123)
n <- nrow(model_data)
train_index <- sample(1:n, size = round(0.8 * n))

train_data <- model_data[train_index, ]
test_data  <- model_data[-train_index, ]

# 10. Fit ordinal logistic regression
ord_model <- polr(
  Customer.Confidence.Level ~ Staff.Behavior +
    Doctor.Communication +
    Patient.experience.national.comparison +
    Patient.Survey.Star.Rating,
  data = train_data,
  Hess = TRUE
)

# 11. Model summary
cat("\nModel Summary:\n")
model_summary <- summary(ord_model)
print(model_summary)

# 12. Calculate p-values (REAL + ROUNDED)

ctable <- coef(summary(ord_model))

# compute p-values safely (avoid underflow)
log_p_values <- log(2) + pnorm(abs(ctable[, "t value"]), lower.tail = FALSE, log.p = TRUE)
p_values <- exp(log_p_values)

# real p-values (scientific format)
real_p <- format(p_values, scientific = TRUE, digits = 5)

# rounded p-values (presentation-friendly)
rounded_p <- ifelse(
  p_values < 0.001,
  "< 0.001",
  round(p_values, 4)
)

# final table
final_table <- data.frame(
  Variable = rownames(ctable),
  Estimate = round(ctable[, "Value"], 4),
  Std_Error = round(ctable[, "Std. Error"], 4),
  t_value = round(ctable[, "t value"], 4),
  Real_p_value = real_p,
  Rounded_p_value = rounded_p,
  stringsAsFactors = FALSE
)

cat("\nFinal Results (Real + Rounded P-values):\n")
print(final_table)

# 13. Predictions on test set
predicted_class <- predict(ord_model, newdata = test_data, type = "class")

# 14. Confusion matrix
cat("\nConfusion Matrix:\n")
conf_matrix <- table(
  Predicted = as.character(predicted_class),
  Actual = as.character(test_data$Customer.Confidence.Level)
)
print(conf_matrix)

# 15. Accuracy
accuracy <- mean(
  as.character(predicted_class) ==
    as.character(test_data$Customer.Confidence.Level)
)

cat("\nAccuracy = ", round(accuracy * 100, 2), "%\n", sep = "")

# 16. Predicted probabilities
predicted_probs <- predict(ord_model, newdata = test_data, type = "probs")

cat("\nFirst 10 predicted probabilities:\n")
print(head(predicted_probs, 10))

# 17. Plot actual confidence distribution
png(
  "results/confidence_distribution.png",
  width = 1200,
  height = 800,
  res = 150
)

barplot(
  table(model_data$Customer.Confidence.Level),
  main = "Distribution of Customer Confidence Level",
  xlab = "Confidence Level",
  ylab = "Count"
)

dev.off()


# 18. Plot predicted class distribution
png(
  "results/predicted_confidence_distribution.png",
  width = 1200,
  height = 800,
  res = 150
)

barplot(
  table(predicted_class),
  main = "Predicted Customer Confidence Level",
  xlab = "Predicted Class",
  ylab = "Count"
)

dev.off()


# 19. Save confusion matrix
png(
  "results/confusion_matrix.png",
  width = 1200,
  height = 800,
  res = 150
)

plot(
  as.table(conf_matrix),
  main = "Confusion Matrix",
  xlab = "Actual Class",
  ylab = "Predicted Class"
)

dev.off()


# 20. Save model results
write.csv(
  final_table,
  "results/model_results.csv",
  row.names = FALSE
)