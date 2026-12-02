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
