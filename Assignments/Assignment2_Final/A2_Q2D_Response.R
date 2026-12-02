# Q2C
# Use vectorization to repeat the previous task

# Set working directory
setwd("C:\\Users\\Alexei Clark\\Documents\\IntroCompBiol\\IntroBiolComp-2026\\IntroBioComp_Student\\Assignments\\Assignment2")

# Load simulated grades table
grades <- read.csv("2214_Grades_sim.csv")

# Establish vectors for all components (vectorized across all rows at once)
grades_vec <- system.time({
  
  # Select columns matching the exact names in 2214_Grades_sim.csv with grep tool
  p_cols <- grep("Practical", names(grades))
  a_cols <- grep("Assignment", names(grades))
  g_cols <- grep("PeerGrading", names(grades))
  
  # Compute category averages of each defined column across all students
  P_avg <- rowMeans(grades[, p_cols])
  A_avg <- rowMeans(grades[, a_cols])
  G_avg <- rowMeans(grades[, g_cols])
  
  # Compute Final Project grade for all students:
  FP <- 0.05*grades$Project_Topic +
    0.10*grades$Project_Proposal_Pres +
    0.425*grades$Project_Final_Report +
    0.425*grades$Project_Final_Pres
  
  # Calculate final grades
  grades$Final_Grade_Vec <- 0.40*P_avg + 0.15*A_avg + 0.15*G_avg + 0.30*FP
})

# State time needed to complete computations
grades_vec

# Print table of average grades
grades$Final_Grade_Vec

# Q2D
# Create a function that can convert a numerical score into a letter grade
get_letter_grade <- function(score) {
  
  # Assign letter grade from highest cutoff down to lowest
  if (score >= 93) {
    letter <- "A"
  } else if (score >= 90) {
    letter <- "A-"
  } else if (score >= 87) {
    letter <- "B+"
  } else if (score >= 83) {
    letter <- "B"
  } else if (score >= 80) {
    letter <- "B-"
  } else if (score >= 77) {
    letter <- "C+"
  } else if (score >= 73) {
    letter <- "C"
  } else if (score >= 70) {
    letter <- "C-"
  } else if (score >= 67) {
    letter <- "D+"
  } else if (score >= 63) {
    letter <- "D"
  } else if (score >= 60) {
    letter <- "D-"
  } else {
    letter <- "F"
  }
  
  return(letter)
}

# Empty character vector to store letter grades for all students
letter_grades <- character(nrow(grades))

# Loop through each student's final grade and assign a letter grade
for (i in 1:nrow(grades)) {
  letter_grades[i] <- get_letter_grade(grades$Final_Grade_Vec[i])
}

# Add Letter_Grade column to the grades table
grades$Letter_Grade <- letter_grades

# Print student number, final numerical grade, and assigned letter grade
print(grades[, c("Student", "Final_Grade_Vec", "Letter_Grade")], digits = 4, row.names = F)