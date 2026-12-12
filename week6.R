
## PART A - LOADING AND MERGING FILES

#load and merge files for all participants into a single file
file_names = dir("~/Downloads/stroop_data")
df = data.frame()

for (file in file_names) {
  temp_data = read.csv(file.path("~/Downloads/stroop_data", file))
  df = rbind(df, temp_data)
}

#count number of participants 
count = 0
for (file in file_names) {
  count = count + 1
}

print(count)

#count number of conditions
length(unique(df$condition))


#missing values for reaction times
missing_number = sum(is.na(df$rt))
missing_percentage = mean(is.na(df$rt))*100


#histogram for reaction times for both conditions separately
congruent_rt <- df$rt[df$condition == "congruent"]
incongruent_rt <- df$rt[df$condition == "incongruent"]

hist(congruent_rt,
     main = "Congruent condition",
     xlab = "Reaction time (ms)",
     col = "lightblue")

hist(incongruent_rt,
     main = "Incongruent condition",
     xlab = "Reaction time (ms)",
     col = "salmon")

## PART B - OUTLIERS
#create outlier function
  outliers <- function(rt) {
    mean_rt <- mean(rt, na.rm = TRUE)
    sd_rt <- sd(rt, na.rm = TRUE)
    is_outlier <- rt > mean_rt + 2 * sd_rt
    return(is_outlier)
  }

#find outliers in subjects
subjects <- unique(df$subject)
all_outliers <- c()
for (i in subjects) {
  subject_rt <- df$rt[df$subject == i]
  subject_outlier <- outliers(subject_rt)
  all_outliers <- c(all_outliers, subject_outlier)
}

#add new column
df$outlier <- all_outliers

### PART C - PRESENTING THE DATA 
#count & print number of outliers
for (i in subjects) {
  number_of_outliers <- sum(df$outlier[df$subject == i], na.rm = TRUE)
  print(paste("subject", i, "number of outliers:", number_of_outliers))
}

#remove outliers and create histograms
df_clean <- subset(df, outlier == FALSE)

congruent_clean <- df_clean$rt[df_clean$condition == "congruent"]
incongruent_clean <- df_clean$rt[df_clean$condition == "incongruent"]

hist(congruent_clean,
     main = "congruent with outliers removed",
     xlab = "reaction time in ms",
     col = "lightblue")
hist(incongruent_clean,
     main = "incongruent with outliers removed",
     xlab = "reaction time in ms",
     col = "salmon")



