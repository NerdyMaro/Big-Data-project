# Hypothesis Testing: T-test
# Forwards vs Midfielders (Goals)

# H0: There is no significant difference in average goals
# between forwards and midfielders.

# H1: There is a significant difference in average goals
# between forwards and midfielders.


# Descriptive stats

# Average goals by pos
aggregate(df$goals,
          list(df$field_position),
          FUN = mean)

# Number of players by pos
aggregate(df$goals,
          list(df$field_position),
          FUN = length)

#just to analyse not for the report

boxplot(split(df$goals,
              df$field_position)[c("Forward", "Midfielder")],
        main = "Goals: Forwards vs Midfielders",
        xlab = "Position",
        ylab = "Goals",
        col = c("orange", "lightblue"))


#Normality Test (Shapiro-Wilk)

shapiro.test(df$goals[df$field_position == "Forward"])

shapiro.test(df$goals[df$field_position == "Midfielder"])


#Welch two sample t-test

t.test(df$goals[df$field_position == "Forward"],
       df$goals[df$field_position == "Midfielder"])


#Wilcoxon rank Sum test

wilcox.test(df$goals[df$field_position == "Forward"],
            df$goals[df$field_position == "Midfielder"])
