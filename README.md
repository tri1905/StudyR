# Human Activity Recognition Using Smartphones - Tidy Dataset Project

This repository contains the R code and documentation for the Getting and Cleaning Data Course Project.

## Files included:
- `run_analysis.R`: The single R script that downloads, cleans, merges, and processes the raw UCI HAR dataset into a tidy summary.
- `CodeBook.md`: A codebook that describes the variables, the data, and the transformations performed to clean up the data.
- `tidy_data.txt`: The final processed independent tidy dataset containing the average of each variable for each activity and each subject.

## How to run the script:
1. Open R or RStudio.
2. Set your working directory to where you cloned this repository.
3. Run `source("run_analysis.R")`.
4. The script will automatically download the raw data (if not present), perform all 5 requested processing steps, and generate `tidy_data.txt` in your directory.