#  Select the required variables
regression_data <- df[, c("passes_attempted", "passes_completed")]


#  Linear Regression Model
model <- lm(passes_completed ~ passes_attempted, data = regression_data)

#  Display the model results
summary(model)

# Visualize the Regression Line
plot(regression_data$passes_attempted,
     regression_data$passes_completed,
     main = "Linear Regression: Passes Attempted vs Completed",
     xlab = "Passes Attempted",
     ylab = "Passes Completed",
     pch = 19,
     col = "purple")

abline(model, col = "black", lwd = 2)












