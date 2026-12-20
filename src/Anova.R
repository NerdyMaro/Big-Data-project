# ==========================================
# Hypothesis Testing: One-Way ANOVA
# Comparing Goals Among Player Positions
# ==========================================

# 1. Generate the Data
anova_data <- data.frame(
  position = df$field_position,
  goals = df$goals
)

anova_data <- na.omit(anova_data)


# 2. Summary Statistics
summary(anova_data)

aggregate(x = anova_data$goals,
          by = list(anova_data$position),
          FUN = "mean")


# 3. Visualize the Data
boxplot(goals ~ as.factor(position),
        data = anova_data,
        main = "Goals Distribution by Position",
        xlab = "Player Position",
        ylab = "Goals")


# 4. Fit the ANOVA Model
model <- aov(goals ~ position, data = anova_data)

summary(model)


# 5. Check Model Assumptions

# Normality of residuals
shapiro.test(residuals(model))

# Homogeneity of variances
bartlett.test(goals ~ position, data = anova_data)


# 6. Post-Hoc Test
TukeyHSD(model)


# 7. Visualize Group Distributions
library(lattice)

densityplot(~ goals,
            group = position,
            data = anova_data,
            auto.key = TRUE)

densityplot(~ log10(goals + 1),
            group = position,
            data = anova_data,
            auto.key = TRUE)

densityplot(~ goals | position,
            data = anova_data)