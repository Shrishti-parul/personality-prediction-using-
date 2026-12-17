# ============================================================
# SHRISHTI PROJECT
# Personality Prediction using Decision Tree in R
# ============================================================
# NOTE:
# This is an educational ML demonstration using synthetic,
# behavior-based data. It is NOT a psychological diagnostic tool.
# ============================================================

# 1. Install/load required packages
packages <- c("rpart", "rpart.plot", "caret", "ggplot2")
new_packages <- packages[!(packages %in% rownames(installed.packages()))]
if(length(new_packages) > 0) install.packages(new_packages, dependencies = TRUE)

library(rpart)
library(rpart.plot)
library(caret)
library(ggplot2)

# 2. Load dataset
data <- read.csv("personality_data.csv", stringsAsFactors = FALSE)
data$personality <- as.factor(data$personality)

cat("\n===== SHRISHTI PROJECT =====\n")
cat("Personality Prediction using Decision Tree\n\n")

cat("Dataset dimensions:", nrow(data), "rows x", ncol(data), "columns\n")
cat("\nFirst 6 rows:\n")
print(head(data))

cat("\nClass distribution:\n")
print(table(data$personality))

# 3. Basic data checks
cat("\nMissing values:\n")
print(colSums(is.na(data)))

# 4. Exploratory visualization
p1 <- ggplot(data, aes(x = personality, fill = personality)) +
  geom_bar(show.legend = FALSE) +
  labs(title = "Personality Class Distribution",
       x = "Personality Class", y = "Number of Participants") +
  theme_minimal()
print(p1)

p2 <- ggplot(data, aes(x = social_interaction, y = screen_time_hours,
                       color = personality)) +
  geom_point(alpha = 0.65) +
  labs(title = "Social Interaction vs Screen Time",
       x = "Social Interaction (1-10)",
       y = "Screen Time (hours/day)") +
  theme_minimal()
print(p2)

# 5. Train/test split: 80/20, stratified by personality
set.seed(123)
train_index <- createDataPartition(data$personality, p = 0.80, list = FALSE)
train_data <- data[train_index, ]
test_data  <- data[-train_index, ]

cat("\nTraining rows:", nrow(train_data))
cat("\nTesting rows :", nrow(test_data), "\n")

# 6. Train ONE main ML algorithm: Decision Tree
# rpart implements recursive partitioning for classification.
model <- rpart(
  personality ~ screen_time_hours + sleep_hours + social_interaction +
    social_events_per_week + study_hours + gaming_hours +
    communication_frequency + home_preference + creative_activity_hours,
  data = train_data,
  method = "class",
  control = rpart.control(cp = 0.01, minsplit = 20)
)

cat("\n===== DECISION TREE MODEL =====\n")
print(model)

# 7. Visualize the trained decision tree
rpart.plot(
  model,
  type = 3,
  extra = 104,
  fallen.leaves = TRUE,
  main = "Personality Prediction Decision Tree"
)

# 8. Predict test data
predictions <- predict(model, test_data, type = "class")

# 9. Confusion matrix and evaluation
cm <- confusionMatrix(predictions, test_data$personality)
cat("\n===== CONFUSION MATRIX =====\n")
print(cm)

cat("\n===== ACCURACY =====\n")
cat(round(cm$overall["Accuracy"] * 100, 2), "%\n")

cat("\n===== CLASS-WISE METRICS =====\n")
print(cm$byClass)

# 10. Feature importance
importance <- model$variable.importance
importance_df <- data.frame(
  Feature = names(importance),
  Importance = as.numeric(importance)
)
importance_df <- importance_df[order(-importance_df$Importance), ]

cat("\n===== FEATURE IMPORTANCE =====\n")
print(importance_df)

p3 <- ggplot(importance_df,
             aes(x = reorder(Feature, Importance), y = Importance)) +
  geom_col() +
  coord_flip() +
  labs(title = "Decision Tree Feature Importance",
       x = "Feature", y = "Importance") +
  theme_minimal()
print(p3)

# 11. Function for a NEW person's prediction
predict_personality <- function(screen_time_hours,
                                sleep_hours,
                                social_interaction,
                                social_events_per_week,
                                study_hours,
                                gaming_hours,
                                communication_frequency,
                                home_preference,
                                creative_activity_hours) {

  new_person <- data.frame(
    screen_time_hours = screen_time_hours,
    sleep_hours = sleep_hours,
    social_interaction = social_interaction,
    social_events_per_week = social_events_per_week,
    study_hours = study_hours,
    gaming_hours = gaming_hours,
    communication_frequency = communication_frequency,
    home_preference = home_preference,
    creative_activity_hours = creative_activity_hours
  )

  result <- predict(model, new_person, type = "class")
  probabilities <- predict(model, new_person, type = "prob")

  cat("\n===== NEW PERSON PREDICTION =====\n")
  cat("Predicted Personality:", as.character(result), "\n")
  cat("\nClass probabilities:\n")
  print(round(probabilities, 3))

  invisible(list(
    prediction = result,
    probabilities = probabilities
  ))
}

# 12. Example prediction
# You can change these values and run again.
example <- predict_personality(
  screen_time_hours = 5.5,
  sleep_hours = 7,
  social_interaction = 7,
  social_events_per_week = 4,
  study_hours = 3,
  gaming_hours = 1.5,
  communication_frequency = 8,
  home_preference = 4,
  creative_activity_hours = 3
)

cat("\n===== PROJECT COMPLETE =====\n")
cat("The model was trained using a Decision Tree and evaluated on unseen test data.\n")
cat("Remember: this project demonstrates ML classification and should not be treated as a psychological assessment.\n")
