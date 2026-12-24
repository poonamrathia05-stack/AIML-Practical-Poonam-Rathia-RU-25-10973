# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -4

# EXPERIMENT 21: Naive Bayes classifier for a small dataset
# Classify whether a person plays tennis from Outlook and Wind.
# Query/example: predict_class({"Outlook":"Sunny", "Wind":"Weak"})
from collections import defaultdict, Counter

# Small categorical training dataset: (Outlook, Wind, Play).
data = [
    ("Sunny", "Weak", "No"), ("Sunny", "Strong", "No"),
    ("Overcast", "Weak", "Yes"), ("Rain", "Weak", "Yes"),
    ("Rain", "Strong", "No"), ("Overcast", "Strong", "Yes"),
    ("Sunny", "Weak", "No"), ("Rain", "Weak", "Yes"),
    ("Overcast", "Weak", "Yes"), ("Sunny", "Strong", "No"),
]

def train_naive_bayes(rows):
    class_counts = Counter(row[-1] for row in rows)
    feature_counts = defaultdict(Counter)
    values = defaultdict(set)
    for row in rows:
        label = row[-1]
        for index, value in enumerate(row[:-1]):
            feature_counts[(label, index)][value] += 1
            values[index].add(value)
    return class_counts, feature_counts, values, len(rows)

def predict_class(features):
    classes, counts, values, total = train_naive_bayes(data)
    scores = {}
    for label, count in classes.items():
        # Start with prior P(class), then multiply conditional probabilities.
        score = count / total
        for index, feature_name in enumerate(("Outlook", "Wind")):
            value = features[feature_name]
            # Laplace smoothing avoids zero probabilities.
            score *= (counts[(label, index)][value] + 1) / (count + len(values[index]))
        scores[label] = score
    return max(scores, key=scores.get), scores

if __name__ == "__main__":
    prediction, probabilities = predict_class({"Outlook": "Sunny", "Wind": "Weak"})
    print("Class scores:", probabilities)
    print("Predicted class:", prediction)
