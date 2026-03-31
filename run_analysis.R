# ============================================================
# run_analysis.R
# Coursera: Getting and Cleaning Data — Course Project
# ============================================================

library(dplyr)

# -------------------------------------------------------
# STEP 0: Load all raw data files
# -------------------------------------------------------

# Set path (change this if your folder is elsewhere)
path <- "UCI HAR Dataset"

# Load feature names (561 names)
features <- read.table(file.path(path, "features.txt"),
                       col.names = c("index", "feature_name"))

# Load activity labels (1-6 → WALKING, etc.)
activity_labels <- read.table(file.path(path, "activity_labels.txt"),
                              col.names = c("activity_id", "activity_name"))

# Load TRAINING data
X_train      <- read.table(file.path(path, "train", "X_train.txt"),
                           col.names = features$feature_name)
y_train      <- read.table(file.path(path, "train", "y_train.txt"),
                           col.names = "activity_id")
subject_train <- read.table(file.path(path, "train", "subject_train.txt"),
                            col.names = "subject")

# Load TEST data
X_test       <- read.table(file.path(path, "test", "X_test.txt"),
                           col.names = features$feature_name)
y_test       <- read.table(file.path(path, "test", "y_test.txt"),
                           col.names = "activity_id")
subject_test  <- read.table(file.path(path, "test", "subject_test.txt"),
                            col.names = "subject")

# -------------------------------------------------------
# STEP 1: Merge training and test sets into one dataset
# -------------------------------------------------------

train_data <- cbind(subject_train, y_train, X_train)
test_data  <- cbind(subject_test,  y_test,  X_test)
merged_data <- rbind(train_data, test_data)

# -------------------------------------------------------
# STEP 2: Extract only mean() and std() measurements
# -------------------------------------------------------

# Keep subject, activity_id, and any column with "mean." or "std."
# (col.names replaced "()" with "." automatically)
mean_std_data <- merged_data %>%
  select(subject, activity_id,
         matches("mean\\.\\.|std\\.\\.", ignore.case = FALSE))

# -------------------------------------------------------
# STEP 3: Use descriptive activity names
# -------------------------------------------------------

mean_std_data <- mean_std_data %>%
  left_join(activity_labels, by = "activity_id") %>%
  select(-activity_id) %>%                    # remove numeric id
  relocate(activity_name, .after = subject)   # move name next to subject

# -------------------------------------------------------
# STEP 4: Label dataset with descriptive variable names
# -------------------------------------------------------

names(mean_std_data) <- names(mean_std_data) %>%
  gsub("^t",          "Time",              .) %>%
  gsub("^f",          "Frequency",         .) %>%
  gsub("Acc",         "Accelerometer",     .) %>%
  gsub("Gyro",        "Gyroscope",         .) %>%
  gsub("Mag",         "Magnitude",         .) %>%
  gsub("BodyBody",    "Body",              .) %>%
  gsub("\\.mean\\.\\.", ".Mean.",          .) %>%
  gsub("\\.std\\.\\.",  ".StdDev.",        .) %>%
  gsub("\\.$",         "",                .) %>%
  gsub("\\.+",         ".",               .)

# -------------------------------------------------------
# STEP 5: Create second tidy dataset with averages
#         (average of each variable per subject per activity)
# -------------------------------------------------------

tidy_data <- mean_std_data %>%
  group_by(subject, activity_name) %>%
  summarise(across(everything(), mean), .groups = "drop")

# Save to file
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)

cat("Done! tidy_data.txt has", nrow(tidy_data), "rows and",
    ncol(tidy_data), "columns.\n")
# Expected: 180 rows (30 subjects × 6 activities), 68 columns