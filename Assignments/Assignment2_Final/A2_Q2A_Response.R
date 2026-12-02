# Q2A
# Calculate the grade of students out of 100

# Set working directory
setwd("C:\\Users\\Alexei Clark\\Documents\\IntroCompBiol\\IntroBiolComp-2026\\IntroBioComp_Student\\Assignments\\Assignment2")

# Load simulated grades table
grades <- read.csv("2214_Grades_sim.csv")

# Create final grade calculating function
final_grade_calc <- function(student_row) {
  
  # Select columns matching the exact names in 2214_Grades_sim.csv with grep tool, which assists in searching text files
  p_cols <- grep("Practical", names(student_row))
  a_cols <- grep("Assignment", names(student_row))
  g_cols <- grep("PeerGrading", names(student_row))
  
  # Compute category averages of each defined column
  P_avg <- mean(as.numeric(student_row[p_cols]))
  A_avg <- mean(as.numeric(student_row[a_cols]))
  G_avg <- mean(as.numeric(student_row[g_cols]))
  
  # Compute Final Project grade:
  FP <- 0.05*student_row$Project_Topic +
    0.10*student_row$Project_Proposal_Pres +
    0.425*student_row$Project_Final_Report +
    0.425*student_row$Project_Final_Pres
  
  # Compute weighted final grade out of 100
  final_grade <- 0.40*P_avg + 0.15*A_avg + 0.15*G_avg + 0.30*FP
  return(final_grade)
}

# Test Part A on Student 1
final_grade_calc(grades[1, ])