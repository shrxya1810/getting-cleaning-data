# Getting and Cleaning Data — Course Project

## Files in This Repository
| File | Description |
|---|---|
| `run_analysis.R` | Main R script that processes the data |
| `tidy_data.txt` | Output: tidy dataset with averages per subject/activity |
| `CodeBook.md` | Describes all variables and transformations |
| `README.md` | This file |

## How to Run
1. Download the UCI HAR Dataset zip and unzip it.
2. Place `run_analysis.R` in the same directory as the `UCI HAR Dataset` folder.
3. Open R/RStudio and run: `source("run_analysis.R")`
4. Output file `tidy_data.txt` will be created in the working directory.

## What run_analysis.R Does (5 Steps)
1. **Merges** training and test sets into one dataset.
2. **Extracts** only mean and standard deviation measurements (66 features).
3. **Replaces** numeric activity IDs with descriptive names.
4. **Renames** variables to be human-readable.
5. **Creates** a final tidy dataset with the average of each variable grouped by subject and activity (180 rows × 68 columns).

## Dependencies
- R package: `dplyr` (install with `install.packages("dplyr")`)