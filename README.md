# Getting and Cleaning Data - Course Project

## Files
- `run_analysis.R` - the only script; downloads, cleans, and summarizes the data.
- `CodeBook.md` - describes variables, units, and every transformation.
- `tidy_data.txt` - output: average of each mean/std variable per subject and activity.

## How to run
1. Install dplyr if needed: `install.packages("dplyr")`
2. Set the working directory to this repo: `setwd("path/to/repo")`
3. Run `source("run_analysis.R")`
   (it downloads and unzips the UCI HAR Dataset automatically if absent).
4. Read the result with `read.table("tidy_data.txt", header = TRUE)`.

## How the script works
1. Reads `features.txt` and `activity_labels.txt`.
2. Reads the train and test splits (X, y, subject files) and row-binds them (step 1).
3. Selects columns containing `mean()` or `std()` (step 2).
4. Joins activity IDs to activity names (step 3).
5. Expands abbreviations into descriptive variable names (step 4).
6. Groups by subject and activity, averages each variable, and writes
   `tidy_data.txt` (step 5).

Data source: http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones
