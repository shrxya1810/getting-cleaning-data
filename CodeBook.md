# CodeBook — Getting and Cleaning Data Course Project

## Source Data
UCI Human Activity Recognition Using Smartphones Dataset  
http://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones

## Transformations Applied
1. Training and test sets merged into one dataset (10,299 rows).
2. Only mean() and std() features extracted (66 measurement columns).
3. Activity IDs replaced with descriptive names (WALKING, SITTING, etc.).
4. Variable names expanded for readability (e.g., tBodyAcc → TimeBodyAccelerometer).
5. Final tidy dataset created with **averages** per subject per activity.

## Output: tidy_data.txt
- **180 rows** (30 subjects × 6 activities)
- **68 columns** (subject + activity_name + 66 averaged measurements)

## Key Variables
| Variable | Description |
|---|---|
| subject | Subject ID (1–30) |
| activity_name | One of 6 activities (WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING) |
| TimeBodyAccelerometer.Mean.X | Average mean body acceleration, X axis (time domain) |
| TimeBodyAccelerometer.StdDev.X | Std deviation of body acceleration, X axis |
| FrequencyBodyGyroscope.Mean.Z | Average mean gyroscope signal, Z axis (frequency domain) |
| ... | All other columns follow the same naming pattern |

## Units
All measurement values are **normalized and bounded within [-1, 1]** (unitless).