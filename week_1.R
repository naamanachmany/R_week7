#### TASK 1 ####

#Create a script that generates a CSV file containing data for 6 subjects.

#Include the following variables: subject number (1 through 6, in ascending order), gender, age (between 15 and 40), and depression status (1 / 0).
#Combine these variables into a single data structure.
#Save the data structure as a CSV file and ensure that it can be opened in external software (e.g., Excel).

#1. Generate data
subj = c(1,2,3,4,5,6)
gender = c("male", "male", "male", "female", "female", "male")
age = c(15, 29, 31, 28, 20, 35)
depression = c(0, 1, 0, 0, 1, 1)

#combine into a data frame
df = data.frame(subj = subj,
                gender = gender,
                age = age,
                depression, depression
  )

#save data frame to CSV
write.csv(df, "data.csv", row.names = FALSE)


