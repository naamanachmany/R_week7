#### TASK 1 updated ####

#Create a script that generates a CSV file containing data for 6 subjects.

#Include the following variables: subject number (1 through 6, in ascending order), gender, age (between 15 and 40), and depression status (1 / 0).
#Combine these variables into a single data structure.
#Save the data structure as a CSV file and ensure that it can be opened in external software (e.g., Excel).

#1. Generate data
set.seed(42)
n <- 6

subj <- 1:n
gender <- factor(sample(c("male", "female"), n, replace = TRUE))
age = sample(15:40, n, replace = TRUE)
depression = sample(c(0,1), n, replace = TRUE)

#combine into a data frame
df = data.frame(subj, gender, age, depression)

#save data frame to CSV
write.csv(df, "data.csv", row.names = FALSE)


