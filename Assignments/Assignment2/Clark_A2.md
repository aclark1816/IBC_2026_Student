# Assignment #2 Solutions
## The following Markdown file displays the solutions to all homework problems listed. Additional supplementary script files are also included in this folder, and will be referenced when applicable.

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

### This file is saved into this folder as "A2_Q1A_Response.R" and displays the sums of two unbiased dice rolls over the course of 100,000 simulations. A two_dice_roll function was created, which encapsulated a "dice_sums" vector. This vector was gradually populated by 100,000 iterations of running 2 dice rolls in a for loop. The probability of each dice roll occurrence was calculated based on the proportion of each result in the 100,000 simulations that were ran.
