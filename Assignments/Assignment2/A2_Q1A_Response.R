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