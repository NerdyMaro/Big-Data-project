
# Export the cleaned dataset
write.csv(df, "data/cleaned_dataset.csv", row.names = FALSE)

# Set seed for reproducibility
set.seed(123)

# Split dataset into training and testing sets
sample_index <- sample(
  seq_len(nrow(df)),
  size = floor(0.8 * nrow(df))
)

train_df <- df[sample_index, ]
test_df <- df[-sample_index, ]

# Check the dimensions
dim(train_df)
dim(test_df)

# Check the split proportions
nrow(train_df) / nrow(df)
nrow(test_df) / nrow(df)

# Export training and testing datasets
write.csv(train_df, "data/train_dataset.csv", row.names = FALSE)
write.csv(test_df, "data/test_dataset.csv", row.names = FALSE)
