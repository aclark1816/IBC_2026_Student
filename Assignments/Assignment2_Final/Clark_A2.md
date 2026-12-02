# Assignment #2 Solutions
## The following Markdown file displays the solutions to all homework problems listed. Additional supplementary script files are also included in this folder and will be referenced when applicable.

## Q1: Loaded Dice Problem
### The following answers are in regard to the fairness of dice rolls.
## Part A: "Write an R function that uses simulation to generate the expected distribution of sums of two fair dice (i.e. dice equally likely to land on any face)."

```R
# Q1A
# Objective: Simulate the distribution of the sum of two fair dice rolls

# Create function for two_dice_roll
two_dice_roll <- function(nExp = 100000) {
  
  # Define empty vector to save results
  dice_sums <- c()
  
  # Simulate rolling two fair dice nExp (number of experiments) times
  for (i in 1:nExp) {
    
    # Sample two dice (with values from 1 to 6) with equal probability (1/6)
    roll <- sample(1:6, size = 2, prob = rep(1/6, 6), replace = TRUE)
    
    # Save the sum of the two dice
    dice_sums[i] <- sum(roll)
  }
  
  # Calculate probabilities for each sum
  probs <- table(dice_sums) / nExp
  return(probs)
}

# Run 100,000 simulations
probs <- two_dice_roll(nExp = 100000)
probs
```

### This file is saved into this folder as "A2_Q1A_Response.R" and displays the sums of two unbiased dice rolls over the course of 100,000 simulations. A two_dice_roll function was created, which encapsulated a "dice_sums" vector. This vector was gradually populated by 100,000 iterations of running 2 dice rolls in a for loop. The probability of each dice roll occurrence was calculated based on the proportion of each result in the 100,000 simulations that were run.

### Example Output:
<img width="664" height="50" alt="image" src="https://github.com/user-attachments/assets/0dfc715c-f68f-453a-9583-46342e464125" />

## Part B: "Use your function from point A to calculate the probability of the dice adding to exactly 7, less than 7, and more than 7."

```R
# Q1A
# Objective: Simulate the distribution of the sum of two fair dice rolls

# Create function for two_dice_roll
two_dice_roll <- function(nExp = 100000) {
  
  # Define empty vector to save results
  dice_sums <- c()
  
  # Simulate rolling two fair dice nExp (number of experiments) times
  for (i in 1:nExp) {
    
    # Sample two dice (with values from 1 to 6) with equal probability (1/6)
    roll <- sample(1:6, size = 2, prob = rep(1/6, 6), replace = TRUE)
    
    # Save the sum of the two dice
    dice_sums[i] <- sum(roll)
  }
  
  # Calculate probabilities for each sum
  probs <- table(dice_sums) / nExp
  return(probs)
}

# Run 100,000 simulations
probs <- two_dice_roll(nExp = 100000)
probs

# Q1B
# Calculate the probability of a result of less than 7, exactly 7, and more than 7

# Extract numeric sum values from the table names
sums <- as.numeric(names(probs))

# Probability of rolling less than 7 (sums 2 through 6)
p_less_7 <- sum(probs[sums < 7])
p_less_7

# Probability of rolling exactly 7
p_exact_7 <- probs[sums == 7]
p_exact_7

# Probability of rolling more than 7 (sums 8 through 12)
p_more_7 <- sum(probs[sums > 7])
p_more_7
```

### Answering this prompt requires the code from the previous prompt, with the inclusion of individual variables that simply quantify the proportions of each dice roll. These calculations are performed via the "sums" variable, which is identified by the table heading established previously. This file is saved as "A2_Q1B_Response.R" in this folder.

### Example Output:
<img width="445" height="214" alt="image" src="https://github.com/user-attachments/assets/d933292c-8410-4bc2-a3fb-79de3db2c07b" />

## Part C: "Your friend has bet that the dice would add to less than 7 three times and won all three. They then bet for exactly seven twice, and again win both times. You, on the other hand, lose every time. Use your function to calculate the probability that your friend's winning streak is due to chance if they were using fair dice."

```R
# Q1A
# Objective: Simulate the distribution of the sum of two fair dice rolls

# Create function for two_dice_roll
two_dice_roll <- function(nExp = 100000) {
  
  # Define empty vector to save results
  dice_sums <- c()
  
  # Simulate rolling two fair dice nExp (number of experiments) times
  for (i in 1:nExp) {
    
    # Sample two dice (with values from 1 to 6) with equal probability (1/6)
    roll <- sample(1:6, size = 2, prob = rep(1/6, 6), replace = TRUE)
    
    # Save the sum of the two dice
    dice_sums[i] <- sum(roll)
  }
  
  # Calculate probabilities for each sum
  probs <- table(dice_sums) / nExp
  return(probs)
}

# Run 100,000 simulations
probs <- two_dice_roll(nExp = 100000)
probs

# Q1B
# Calculate the probability of a result of less than 7, exactly 7, and more than 7

# Extract numeric sum values from the table names
sums <- as.numeric(names(probs))

# Probability of rolling less than 7 (sums 2 through 6)
p_less_7 <- sum(probs[sums < 7])
p_less_7

# Probability of rolling exactly 7
p_exact_7 <- probs[sums == 7]
as.numeric(p_exact_7)

# Probability of rolling more than 7 (sums 8 through 12)
p_more_7 <- sum(probs[sums > 7])
p_more_7

# Q1C
# Calculate the probability of the friend's winning streak being due to chance.

# Odds of all five rolls occuring in order
streak_chance <- (p_less_7)*(p_less_7)*(p_less_7)*(as.numeric(p_exact_7))*(as.numeric(p_exact_7))
as.numeric(streak_chance)
```

### Answering this prompt required the code from the previous two prompts, with a simple adjustment for calculating the odds of a particular dice roll occurring. From a simulation, an expected probability of 0.002 was determined (from multiplying the individual odds of each dice roll occurring). Therefore, this is within the significance threshold, which is often standardized as 0.05, meaning that the null hypothesis that the dice game was fair was rejected. The file containing this code is listed as "A2_Q1C_Response.R" in this folder.

### Example Output:
<img width="380" height="59" alt="image" src="https://github.com/user-attachments/assets/eda9866c-cf41-4e24-ac14-a50bfda97a95" />

## Q2: Calculating Final Grades
### The following prompts concern calculating a final grade.
## Part A: "Write an R function that calculates the final grade out of 100 for a single student."

```R
## Q2A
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
```

### The previous code establishes a function to calculate the average grade of any student using the object "student_row" in the final_grade_calc function to parse through all data. The columns for practicals, assignments, and peer grading tasks were saved in appropriately named variables, and the mean of each column was saved in appropriately named variables. The final project grade is a culmination of several different aspects, including multiple presentations, a report, and a topic proposal. As such, this category does not require an average score, but rather a summation of each variable. These components were all factored into a final grade equation. Finally, this was tested on student 1. This script is saved in a file entitled "A2_Q2A_Response" and the output of this script is displayed below.

<img width="236" height="47" alt="image" src="https://github.com/user-attachments/assets/4fcc2f89-f81e-4f3a-a530-1e210889c4a1" />

## Part B: "Use a loop to apply this function to the whole table, and create a column for the final grade."

```R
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

# Q2B
# Use a loop to apply this function to the whole table

# Establish loop
grades_loop <- system.time({
  
  # Empty list for final grades
  final_loop <- c()
  
  # For loop, cycles through the grades in each row
  for (i in 1:nrow(grades)) {
    
    # final_loop runs the calc_final_grade function for each student
    final_loop[i] <- final_grade_calc(grades[i, ])
  }
  
  grades$Final_Grade_Loop <- final_loop
})

# Prints final grades
final_loop

# Prints runtime
grades_loop
```

### The previous code combines the first prompt and simply establishes a for loop that repeats the final_grade_calc function for each student. The output includes a list of the final grades for each student in order (i.e., student 1, student 2, student 3 etc.) and then a printing of the runtime, which is used to determine code efficiency. This was stored in a file titled "A2_Q2B_Response.R" and the code response is listed below.

<img width="314" height="167" alt="image" src="https://github.com/user-attachments/assets/787fde83-0053-4b92-8a6c-e0eefef82d52" />

## Part C: "Use vectorization to perform the same task as in part B. Which way is faster? You can use system.time() to measure execution times in R."

```R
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

# State time needed to complete computations
grades_vec

# Print table of average grades
grades$Final_Grade_Vec
```

### The previous code, with simple modifications from part A, performs the same function as the for-loop script, except it's faster. Replacing the function established in part A, these vectors directly accommodate and display the average grades for each student at the same time, rather than one student at a time. As such, the script performed marginally faster, with an unmeasurably small amount of time needed to run the script. However, using a for loop, an unmeasurably small amount of time was needed for the script to function. However, since vectorization is understood to be faster, it is likely that the script did run faster, although both were immeasurable up to the hundredth decimal place. This discrepancy would be more pronounced in a larger dataset. This script is listed as "A2_Q2C_Response.R" in the folder, and the output is listed below.

<img width="355" height="167" alt="image" src="https://github.com/user-attachments/assets/a01777ca-ec29-4a9d-84ad-343135077dca" />

## Part D: "Write an R function that generates a letter grade from a final grade, and use it to assign letter grades to all students in the class."

```R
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
```

### The previous script utilizes the script from the previous prompt, but expands upon it to identify a letter grade. This is performed through a series of if-else statements, which delineate the thresholds to meet each individual letter grade. This was incorporated into a function, which was then dispersed through a for-loop in order to apply the methodology to each student. These results were stored in a vector and were then incorporated into a table to display the results. This script is in this folder and is listed as "A2_Q2D_Response.R" and the results of this script are displayed below.

<img width="283" height="263" alt="image" src="https://github.com/user-attachments/assets/415bd9d8-acfc-4044-bb12-2caa14ae7173" />

## Q3: Parallelize That!
## Part A: "Log into VT's Tinkercliffs cluster, and navigate to the folder /scratch/marquezlab/BIOL2214/"

### Code typed into PowerShell for authentication:
```Bash
ssh aclark1816@tinkercliffs.arc.vt.edu
```

### Code typed in Bash to navigate:
```Bash
cd "/scratch/marquezlab/BIOL2214/"

# This is not necessary, but was used to confirm that the folder contents were as expected
ls -lh
```

### The previous code simply allows the user to log into tinkercliff and navigate to the assignment folder. Then, the folder is listed to confirm that the necessary files that are intended to be there are present.

## Part B: "Create a folder with your name within /scratch/marquezlab/BIOL2214, and navigate there"
```Bash
# Make new directory for this assignment
mkdir Alexei_Clark_A2

# Navigate within the folder
cd Alexei_Clark_A2
```

### The previous code simply allows the user to make a directory and navigate into it with basic bash commands.

## Part C: "From the folder with your name on it, run the do in the download_clean_qc.sh script on each of the 58 accession numbers on SampleList.txt. For efficiency, run one job per accession. Request 2 CPUs and 8Gb memory. A loop over all accession numbers will be the easiest way to do this. Once you're done, you should have several files in your directory, namely two .html, .fastq.gz, and .zip files per accession, as well as one folder and one .log file per accession. Leave these files in the folder for grading."

```Bash
# Put every line into accessions variable
accessions=$(cat /scratch/marquezlab/BIOL2214/SampleList.txt)

# Loop each accession number
for sample in $accessions; do
  export sample
  sbatch \
    --account=biol2214 \
    --job-name="$sample" \
    --cpus-per-task=2 \
    --mem=8G \
    --time=1:00:00 \
    /scratch/marquezlab/BIOL2214/download_clean_qc.sh
done 
```

### The previous code resolves this prompt, as it first loads every accession number into the accession variable. A separate slurm job is submitted for each accession number, as enabled by the for loop, and is downloaded into the folder. Although the syntax appears slightly different from in-class practice, it is functionally the same, with backslashes preserving the for-loop structure.

### All files are uploaded into TinkerCliffs under a folder containing my name. 523 files in total should be present.


