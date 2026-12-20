#  Select the required variables
regression_data <- train_df[, c("passes_attempted", "passes_completed")]


#  Linear Regression Model
model <- lm(passes_completed ~ passes_attempted, data = regression_data)


#  Display the model results
summary(model)


#  Predict using the Test Data
predictions <- predict(model, newdata = test_df)


#  Evaluate the Model
actual_values <- test_df$passes_completed

RMSE <- sqrt(mean((actual_values - predictions)^2))

MAE <- mean(abs(actual_values - predictions))

R_squared <- 1 - sum((actual_values - predictions)^2) /
  sum((actual_values - mean(actual_values))^2)

cat("RMSE:", RMSE, "\n")
cat("MAE:", MAE, "\n")
cat("Test R-squared:", R_squared, "\n")


# Visualize the Regression Line
plot(test_df$passes_attempted,
     test_df$passes_completed,
     main = "Linear Regression: Passes Attempted vs Completed",
     xlab = "Passes Attempted",
     ylab = "Passes Completed",
     pch = 19,
     col = "purple")

abline(model, col = "black", lwd = 2)

#  Select the required variables
regression_data <- train_df[, c("minutes_played", "goals")]


#  Linear Regression Model
model <- lm(goals ~ minutes_played, data = regression_data)


#  Display the model results
summary(model)


#  Predict using the Test Data
predictions <- predict(model, newdata = test_df)


#  Evaluate the Model
actual_values <- test_df$goals

RMSE <- sqrt(mean((actual_values - predictions)^2))

MAE <- mean(abs(actual_values - predictions))

R_squared <- 1 - sum((actual_values - predictions)^2) /
  sum((actual_values - mean(actual_values))^2)

cat("RMSE:", RMSE, "\n")
cat("MAE:", MAE, "\n")
cat("Test R-squared:", R_squared, "\n")


# Visualize the Regression Line
plot(test_df$minutes_played,
     test_df$goals,
     main = "Linear Regression: Minutes Played vs Goals",
     xlab = "Minutes Played",
     ylab = "Goals",
     pch = 19,
     col = "purple")

abline(model, col = "black", lwd = 2)
