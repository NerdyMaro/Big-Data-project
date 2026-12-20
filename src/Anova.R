# ==========================================
# Hypothesis Testing: One-Way ANOVA
# Comparing Top Speed Among Outfield Positions
# ==========================================

# 1. Generate the Data
anova_data <- data.frame(
  position = df$field_position,
  top_speed = df$top_speed,
  minutes_played = df$minutes_played
)

anova_data <- na.omit(anova_data)

anova_data <- anova_data[anova_data$minutes_played >= 90 &
                           anova_data$position != "Goalkeeper", ]


# 2. Summary Statistics
summary(anova_data)

aggregate(x = anova_data$top_speed,
          by = list(anova_data$position),
          FUN = "mean")

table(anova_data$position)


# 3. Visualize the Data
boxplot(top_speed ~ as.factor(position),
        data = anova_data,
        main = "Top Speed Distribution by Position",
        xlab = "Player Position",
        ylab = "Top Speed (km/h)",
        col = "pink")


# 4. Fit the ANOVA Model
model <- aov(top_speed ~ position, data = anova_data)

summary(model)


# 5. Check Model Assumptions

# Normality of residuals
shapiro.test(residuals(model))

# Homogeneity of variances
fligner.test(top_speed ~ position, data = anova_data)


# 6. Post-Hoc Test
TukeyHSD(model)


# 7. Visualize Group Distributions
library(lattice)

densityplot(~ top_speed,
            group = position,
            data = anova_data,
            auto.key = TRUE)

densityplot(~ top_speed | position,
            data = anova_data)
