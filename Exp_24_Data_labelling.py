# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -4

# EXPERIMENT 24: Data labelling and categorization using Iris-like data
# Uses a small built-in sample so no download is needed.
# Query/example: label_flower(5.1, 3.5, 1.4, 0.2)

samples = [
    (5.1, 3.5, 1.4, 0.2), (4.9, 3.0, 1.4, 0.2),
    (6.4, 3.2, 4.5, 1.5), (5.9, 3.0, 4.2, 1.5),
    (6.5, 3.0, 5.8, 2.2), (7.1, 3.0, 5.9, 2.1),
]

def label_flower(sepal_length, sepal_width, petal_length, petal_width):
    """Simple petal-based rules to categorize the sample flower."""
    if petal_length < 2.5 and petal_width < 0.8:
        return "Iris-setosa"
    if petal_length < 5.0 and petal_width < 1.8:
        return "Iris-versicolor"
    return "Iris-virginica"

print("SepalL SepalW PetalL PetalW -> Label")
for row in samples:
    print(*row, "->", label_flower(*row))
