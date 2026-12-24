# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -5

# EXPERIMENT 26: Demonstrate bias-variance tradeoff using threshold complexity
# A toy 1-D classifier is tested with low, medium, and high complexity.

# Training observations (x, class); labels are 0 or 1.
train = [(1,0),(2,0),(3,0),(4,1),(5,1),(6,1)]
# Separate test observations help illustrate generalization.
test = [(1.5,0),(2.5,0),(3.5,1),(4.5,1),(5.5,1)]

def predict(x, threshold):
    return 1 if x >= threshold else 0

def accuracy(rows, threshold):
    correct = sum(predict(x, threshold) == label for x, label in rows)
    return correct / len(rows)

# Simple model family: one decision threshold. Thresholds farther from the
# data boundary can underfit; a threshold selected to training data may generalize.
for description, threshold in [
    ("Underfit-like threshold", 1.0),
    ("Balanced threshold", 3.5),
    ("Overfit-like threshold", 5.9),
]:
    print(description)
    print("  threshold:", threshold)
    print(f"  training accuracy: {accuracy(train, threshold):.2%}")
    print(f"  test accuracy:     {accuracy(test, threshold):.2%}")

print("\nInterpretation: a model should fit training data while also performing well on unseen data.")
