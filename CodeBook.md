# CodeBook - UCI HAR Tidy Dataset

This codebook describes the data, variables, and transformations applied to create the final `tidy_data.txt` dataset.

## 1. Data Source
The raw data comes from the "Human Activity Recognition Using Smartphones Dataset" which recorded 30 subjects performing 6 daily activities while wearing a Samsung Galaxy S II smartphone.

## 2. Transformations Applied (The 5 Steps)
1. **Merging**: Joined `X_train.txt`, `y_train.txt`, and `subject_train.txt` with their respective test counterparts using `rbind()` and `cbind()`.
2. **Extraction**: Filtered out all columns that did not contain `mean()` or `std()` in their signal names.
3. **Naming**: Replaced activity integers (1-6) with human-readable factors (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`).
4. **Labeling**: Sanitized column names by expanding prefixes (`t` to `time`, `f` to `frequency`) and removing special characters (`()`, `-`).
5. **Aggregation**: Grouped data by `subject` and `activity` to calculate the mean for each measurement across 180 distinct scenarios.

## 3. Variables in Final Dataset
- `subject`: ID of the participant (Integer: 1 to 30)
- `activity`: Type of activity performed (Factor with 6 levels)
- `timeBodyAccelerometerMeanX / Y / Z`: Average time-domain body acceleration mean along X, Y, and Z axes.
- [Liệt kê thêm một số biến mẫu tương tự từ tên cột đã chuẩn hóa...]