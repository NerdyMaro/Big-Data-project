
# Select the variables 
cluster_data <- df[, c("goals", "assists",
                       "minutes_played.x", "passing_accuracy...")]

# Scale 
scaled_data <- scale(cluster_data)

# Elbow Method
set.seed(201106)

wss <- numeric(10)

for (k in 1:10) {
  km <- kmeans(scaled_data, centers = k, nstart = 25)
  wss[k] <- km$tot.withinss
}

plot(1:10, wss,
     type = "b",
     pch = 19,
     main = "Elbow Method",
     xlab = "Number of Clusters (K)",
     ylab = "Total Within-Cluster Sum of Squares")

# K-Means with K = 5
set.seed(201106)

km <- kmeans(scaled_data, centers = 5, nstart = 25)

# Display the number of players in each cluster
table(km$cluster)

# Visualize the clusters
plot(scaled_data[, 1], scaled_data[, 2],
     col = km$cluster,
     pch = 19,
     main = "K-Means Clustering (K = 5)",
     xlab = "Goals",
     ylab = "Assists",
     cex=1.5)
plot(scaled_data,
     col = km$cluster,
     pch = 19,
     main = "K-Means Clustering (K = 5)",
     cex=2)

# Display the average values for each cluster
aggregate(cluster_data,
          by = list(Cluster = km$cluster),
          FUN = mean)