#Player age distribution 
hist(df$age,
     main = "Age Distribution",
     xlab = "Age",
     col = "pink",xlim = c(15,40),breaks = 7)

par(mfrow=c(2,1))
# Players by Positions
barplot(table(df$field_position),
        main = "Players by Position",
        xlab = "Position",
        ylab = "Number of Players",
        col = c("skyblue", "orange", "pink", "lightgreen"))


position_count <- table(df$field_position)
percent <- round(position_count / sum(position_count) * 100, 1)
pie_labels <- paste0(names(position_count), " ", percent, "%")
pie(position_count, labels = pie_labels,
    main = "Players by Position",
    col = c("skyblue", "orange", "pink", "lightgreen"))
par(mfrow = c(1, 1))


# Goals Distribution
barplot(table(factor(df$goals, levels = 0:5)),
        main = "Goals Distribution",
        xlab = "Goals",
        ylab = "Frequency",
        col = "pink",
        ylim = c(0, 600),
        space = 0)

# Average Goals by Position
avg_goals <- aggregate(df$goals, list(df$field_position), FUN=mean)

barplot(avg_goals$x,names.arg=avg_goals$Group.1,
        main = "Average Goals by Position",
        ylab = "Average Goals",
        col = "lavender")

# Goals vs Minutes Played

plot(df$minutes_played, df$goals,
     main = "Goals vs Minutes Played",
     xlab = "Minutes Played",
     ylab = "Goals",
     col = "magenta",
     pch=19)


# Assists by Position
avg_assists <- aggregate(df$assists ,list(df$field_position),
                         FUN = mean)

barplot(avg_assists$x,
        names.arg = avg_assists$Group.1,
        main = "Average Assists by Position",
        xlab = "Position",
        ylab = "Average Assists",
        col = "pink")
#  Top 10 Goal Scorers

top_players <- head(df[order(-df$goals),
                       c("player_name", "goals")], 10)

old_par <- par(mar = c(5, 10, 4, 2))
barplot(top_players$goals,
        names.arg = top_players$player_name,
        horiz = TRUE,
        las = 1,
        main = "Top 10 Goal Scorers",
        col="lavender")
par(old_par)
# 8. Goals vs Assists
plot(df$goals, df$assists,
     main = "Goals vs Assists",
     xlab = "Goals",
     ylab = "Assists",
     col = "purple",
     pch=19)

# Top 10 Nationalities
old_par <- par(mar = c(8, 4, 4, 2))

nationality_count <- sort(table(df$nationality),
                          decreasing = TRUE)

top_nationalities <- head(nationality_count, 10)

barplot(top_nationalities,
        main = "Top 10 Nationalities",
        ylab = "Number of Players",
        las = 2,
        col = "pink")
par(old_par)
#  Top 10 Teams by Goals
old_par <- par(mar = c(12, 4, 4, 2))

team_goals <- aggregate(df$goals, list(df$team), FUN = sum)
team_goals <- team_goals[order(-team_goals$x), ]
top_teams <- head(team_goals, 10)
barplot(top_teams$x,
        names.arg = top_teams$Group.1,
        main = "Top 10 Teams by Goals",
        ylab = "Total Goals",
        las = 2,
        col = "lavender")
par(old_par)

boxplot(split(df$passing_accuracy..., df$field_position),
        main = "Passing Accuracy by Position",
        xlab = "Position",
        ylab = "Passing Accuracy",
        col = c("lightcyan","pink","lavender","orange")
        
)


