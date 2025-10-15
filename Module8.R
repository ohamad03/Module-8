library(plyr)

student6 = read.table(file.choose(), header = TRUE, stringsAsFactors = FALSE)

str(student6)

head(student6)

#Step 2
student6 = read.table(file.choose(), header = TRUE, stringsAsFactors = FALSE, sep = ",")

str(student6)

head(student6)

gender_mean = ddply(student6, "Sex", summarise, GradeAverage = mean(Grade, na.rm = TRUE))

gender_mean

#stp 3
write.table(gender_mean, file = "gender_mean.txt", sep = "\t", row.names = FALSE)

list.files(pattern = "gender_mean.txt")

#step 4
i_students = subset(student6, grepl("[iI]", student6$Name))

i_students

#step 5
write.csv(i_students$Name, file = "i_students.csv", row.names = FALSE, quote = FALSE)

#Step 6
write.csv(i_students, file = "i_students_full.csv", row.names = FALSE)

list.files(pattern = "*.txt|*.csv")
