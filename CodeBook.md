# Code Book

## Source data
UCI Human Activity Recognition Using Smartphones dataset (Samsung Galaxy S
accelerometer and gyroscope, 30 volunteers, 6 activities). See the original
`features_info.txt` and `README.txt` in the download for the signal processing.

## Transformations (performed by run_analysis.R)
1. Read train (7352 rows) and test (2947 rows) sets, attaching subject IDs and
   activity IDs, and merged them into 10299 rows x 563 columns.
2. Kept only variables whose original name contains `mean()` or `std()`
   -> 66 measurement variables. `meanFreq()` and `angle()` variables excluded.
3. Replaced activity IDs with the labels from `activity_labels.txt` (lowercased).
4. Renamed variables to descriptive names (see "Naming rules").
5. Grouped by subject and activity and took the mean of every variable
   -> 180 rows (30 subjects x 6 activities) x 68 columns, saved as `tidy_data.txt`.

## Identifier variables
| Variable | Type | Values |
|---|---|---|
| subject | integer | 1-30, the volunteer ID |
| activity | character | walking, walking_upstairs, walking_downstairs, sitting, standing, laying |

## Measurement variables (66)
All are the **mean, per subject and activity, of the original normalized
feature**. Original features are normalized to [-1, 1], so they are
**unitless**. (Acceleration was originally in standard gravity units `g`,
gyroscope in radians/second, before normalization.)

Naming rules:
- Prefix `time` = time-domain signal; `frequency` = frequency-domain (FFT) signal
- `Body` / `Gravity` = body motion vs. gravitational component
- `Accelerometer` / `Gyroscope` = sensor; `Jerk` = jerk signal; `Magnitude` = Euclidean magnitude
- `Mean` = mean value; `Std` = standard deviation
- `X`, `Y`, `Z` = axis (absent for magnitude signals)

Variables (each exists with `Mean` and `Std`, and with X/Y/Z where applicable):
- timeBodyAccelerometer{Mean,Std}{X,Y,Z}
- timeGravityAccelerometer{Mean,Std}{X,Y,Z}
- timeBodyAccelerometerJerk{Mean,Std}{X,Y,Z}
- timeBodyGyroscope{Mean,Std}{X,Y,Z}
- timeBodyGyroscopeJerk{Mean,Std}{X,Y,Z}
- timeBodyAccelerometerMagnitude{Mean,Std}
- timeGravityAccelerometerMagnitude{Mean,Std}
- timeBodyAccelerometerJerkMagnitude{Mean,Std}
- timeBodyGyroscopeMagnitude{Mean,Std}
- timeBodyGyroscopeJerkMagnitude{Mean,Std}
- frequencyBodyAccelerometer{Mean,Std}{X,Y,Z}
- frequencyBodyAccelerometerJerk{Mean,Std}{X,Y,Z}
- frequencyBodyGyroscope{Mean,Std}{X,Y,Z}
- frequencyBodyAccelerometerMagnitude{Mean,Std}
- frequencyBodyAccelerometerJerkMagnitude{Mean,Std}
- frequencyBodyGyroscopeMagnitude{Mean,Std}
- frequencyBodyGyroscopeJerkMagnitude{Mean,Std}

Why the data is tidy: each variable is one column, each subject-activity
observation is one row, and there is one observational unit per table.
