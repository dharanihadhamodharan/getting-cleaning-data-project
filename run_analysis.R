# run_analysis.R
# Getting and Cleaning Data - Course Project
# Produces tidy_data.txt from the UCI HAR Dataset.

library(dplyr)

# ---- 0. Download and unzip the data (only if not already present) -----------
data_url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_file <- "UCI_HAR_Dataset.zip"
base_dir <- "UCI HAR Dataset"

if (!file.exists(base_dir)) {
  if (!file.exists(zip_file)) download.file(data_url, zip_file, mode = "wb")
  unzip(zip_file)
}

# ---- 1. Read reference tables -----------------------------------------------
features   <- read.table(file.path(base_dir, "features.txt"),
                         col.names = c("index", "feature"),
                         stringsAsFactors = FALSE)
activities <- read.table(file.path(base_dir, "activity_labels.txt"),
                         col.names = c("activity_id", "activity"),
                         stringsAsFactors = FALSE)

# ---- 2. Helper to read one split (train or test) ----------------------------
read_split <- function(split) {
  x <- read.table(file.path(base_dir, split, paste0("X_", split, ".txt")))
  y <- read.table(file.path(base_dir, split, paste0("y_", split, ".txt")),
                  col.names = "activity_id")
  s <- read.table(file.path(base_dir, split, paste0("subject_", split, ".txt")),
                  col.names = "subject")
  names(x) <- features$feature
  cbind(subject = s$subject, activity_id = y$activity_id, x)
}

# ---- 3. Merge training and test sets (Step 1) -------------------------------
merged <- rbind(read_split("train"), read_split("test"))

# ---- 4. Keep only mean() and std() measurements (Step 2) --------------------
# meanFreq() and the angle(...) variables are deliberately excluded:
# they are not direct mean/std estimates of a measurement.
keep <- grepl("-(mean|std)\\(\\)", names(merged))
merged <- merged[, c(TRUE, TRUE, keep[-(1:2)])]

# ---- 5. Descriptive activity names (Step 3) ---------------------------------
merged <- merged %>%
  left_join(activities, by = "activity_id") %>%
  select(subject, activity, everything(), -activity_id)
merged$activity <- tolower(merged$activity)

# ---- 6. Descriptive variable names (Step 4) ---------------------------------
clean_names <- names(merged)
clean_names <- gsub("-mean\\(\\)", "Mean", clean_names)
clean_names <- gsub("-std\\(\\)",  "Std",  clean_names)
clean_names <- gsub("-", "", clean_names)
clean_names <- gsub("^t", "time", clean_names)
clean_names <- gsub("^f", "frequency", clean_names)
clean_names <- gsub("Acc",  "Accelerometer", clean_names)
clean_names <- gsub("Gyro", "Gyroscope", clean_names)
clean_names <- gsub("Mag",  "Magnitude", clean_names)
clean_names <- gsub("BodyBody", "Body", clean_names)
names(merged) <- clean_names

# ---- 7. Independent tidy data set of averages (Step 5) ----------------------
tidy <- merged %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop") %>%
  arrange(subject, activity)

write.table(tidy, "tidy_data.txt", row.names = FALSE)
