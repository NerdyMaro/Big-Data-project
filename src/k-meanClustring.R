
# Select the variables
cluster_data <- df[, c("goals", "assists",
                       "minutes_played", "passing_accuracy...")]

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


set.seed(201106)

km <- kmeans(scaled_data, centers = 5, nstart = 25)


cluster_sizes <- table(km$cluster)
print(cluster_sizes)


# Visualize the clusters
set.seed(201106)
plot(jitter(cluster_data$goals, amount = 0.2),
     jitter(cluster_data$assists, amount = 0.2),
     col = km$cluster,
     pch = 19,
     main = "K-Means Clustering (K = 5): Goals vs Assists",
     xlab = "Goals (jittered)",
     ylab = "Assists (jittered)",
     cex = 1.2)
legend("topright", legend = paste("Cluster", 1:5), col = 1:5, pch = 19)

pairs(cluster_data,
      labels = c("Goals", "Assists", "Minutes Played", "Passing Accuracy (%)"),
      col = km$cluster,
      pch = 19,
      main = "K-Means Clusters Across All Variables (K = 5)")


cluster_averages <- aggregate(cluster_data,
                              by = list(Cluster = km$cluster),
                              FUN = mean)

print(cluster_averages)


library(cluster)

sil <- silhouette(km$cluster, dist(scaled_data))

average_silhouette <- mean(sil[, "sil_width"])

cat("Average Silhouette Score:", average_silhouette, "\n")

plot(sil,
     main = "Silhouette Plot for K-Means (K = 5)")
