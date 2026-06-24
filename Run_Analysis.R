library(tidyverse)

# Tăng thời gian chờ (timeout) lên 300 giây để tránh lỗi mạng chậm
options(timeout = 300)
options(download.file.method = "libcurl")

zip_url  <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_file <- "UCI_HAR_Dataset.zip"
data_dir <- "UCI HAR Dataset"

# Xóa tệp tải dở bị lỗi để tải lại bản sạch hoàn chỉnh
if (file.exists(zip_file) && !file.exists(data_dir)) {
  file.remove(zip_file)
}

if (!file.exists(zip_file) && !file.exists(data_dir)) {
  download.file(zip_url, 
                destfile = zip_file, 
                mode = "wb", 
                headers = c("User-Agent" = "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"))
}

if (!file.exists(data_dir)) {
  unzip(zip_file)
}

features      <- read.table(file.path(data_dir, "features.txt"), col.names = c("index", "featureName"))
activity_labels <- read.table(file.path(data_dir, "activity_labels.txt"), col.names = c("activityCode", "activityName"))

x_train       <- read.table(file.path(data_dir, "train", "X_train.txt"))
y_train       <- read.table(file.path(data_dir, "train", "y_train.txt"), col.names = "activityCode")
subject_train <- read.table(file.path(data_dir, "train", "subject_train.txt"), col.names = "subject")

x_test        <- read.table(file.path(data_dir, "test", "X_test.txt"))
y_test        <- read.table(file.path(data_dir, "test", "y_test.txt"), col.names = "activityCode")
subject_test  <- read.table(file.path(data_dir, "test", "subject_test.txt"), col.names = "subject")

colnames(x_train) <- features$featureName
colnames(x_test)  <- features$featureName

x_total       <- rbind(x_train, x_test)
y_total       <- rbind(y_train, y_test)
subject_total <- rbind(subject_train, subject_test)

full_data     <- cbind(subject_total, y_total, x_total)

extracted_data <- full_data %>% 
  select(subject, activityCode, matches("mean\\(\\)|std\\(\\)"))

extracted_data <- extracted_data %>%
  mutate(activityCode = factor(activityCode, 
                               levels = activity_labels$activityCode, 
                               labels = activity_labels$activityName)) %>%
  rename(activity = activityCode)

current_names <- names(extracted_data)
cleaned_names <- current_names %>%
  gsub("^t", "time", .) %>%
  gsub("^f", "frequency", .) %>%
  gsub("Acc", "Accelerometer", .) %>%
  gsub("Gyro", "Gyroscope", .) %>%
  gsub("Mag", "Magnitude", .) %>%
  gsub("BodyBody", "Body", .) %>%
  gsub("-mean\\(\\)", "Mean", .) %>%
  gsub("-std\\(\\)", "Std", .) %>%
  gsub("-", "", .)

colnames(extracted_data) <- cleaned_names

tidy_dataset <- extracted_data %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

write.table(tidy_dataset, "tidy_data.txt", row.name = FALSE)