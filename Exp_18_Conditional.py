# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -3

# EXPERIMENT 18: Conditional and posterior probabilities using Bayes' theorem
# Aim: Calculate prior, likelihood, evidence, and posterior probability.
# Example scenario: disease screening test.

def bayes_posterior(prior, sensitivity, false_positive_rate):
    """Return P(Disease | Positive) using Bayes' theorem."""
    if not all(0 <= value <= 1 for value in
               (prior, sensitivity, false_positive_rate)):
        raise ValueError("All probabilities must be between 0 and 1.")
    numerator = sensitivity * prior
    evidence = numerator + false_positive_rate * (1 - prior)
    if evidence == 0:
        raise ValueError("Posterior is undefined because evidence is zero.")
    return numerator / evidence

# Prior P(D) = 0.01; P(Positive|D) = 0.90; P(Positive|not D) = 0.05.
prior = 0.01
sensitivity = 0.90
false_positive_rate = 0.05
posterior = bayes_posterior(prior, sensitivity, false_positive_rate)

print("Prior probability of disease:", prior)
print("Probability of positive test if diseased:", sensitivity)
print("Probability of false positive:", false_positive_rate)
print("Posterior P(Disease | Positive):", round(posterior, 4))
print("Posterior percentage:", round(posterior * 100, 2), "%")
