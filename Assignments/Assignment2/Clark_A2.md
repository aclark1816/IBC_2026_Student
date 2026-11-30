# Assignment #2 Solutions
## The following Markdown file displays the solutions to all homework problems listed. Additional supplementary script files are also included in this folder and will be referenced when applicable.

## Q1: Loaded Dice Problem
### The following answers simulate weighted and unweighted dice rolls.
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

