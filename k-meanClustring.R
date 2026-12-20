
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


set.seed(201106)

km <- kmeans(scaled_data, centers = 5, nstart = 25)


cluster_sizes <- table(km$cluster)
print(cluster_sizes)


# Visualize the clusters
plot(scaled_data[, 1], scaled_data[, 2],
     col = km$cluster,
     pch = 19,
     main = "K-Means Clustering (K = 5)",
     xlab = "Goals",
     ylab = "Assists",
     cex = 1.5)

plot(scaled_data,
     col = km$cluster,
     pch = 19,
     main = "K-Means Clustering (K = 5)",
     cex = 2)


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
