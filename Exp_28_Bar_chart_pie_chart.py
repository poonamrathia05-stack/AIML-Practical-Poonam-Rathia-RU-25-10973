# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -5

# EXPERIMENT 28: Bar chart, pie chart, and histogram for an AI dataset
# Requires matplotlib: python -m pip install matplotlib
import matplotlib.pyplot as plt

# Small illustrative dataset: number of samples in three categories.
labels = ["Class A", "Class B", "Class C"]
counts = [40, 35, 25]
measurements = [12, 15, 14, 10, 18, 20, 17, 16, 14, 13,
                22, 21, 19, 18, 15, 16, 17, 23, 24, 14]

# Bar chart compares category counts.
plt.figure(figsize=(6, 4))
plt.bar(labels, counts)
plt.title("Number of Samples per Class")
plt.xlabel("Class")
plt.ylabel("Number of samples")
plt.tight_layout()
plt.show()

# Pie chart shows each class's share.
plt.figure(figsize=(6, 4))
plt.pie(counts, labels=labels, autopct="%1.1f%%", startangle=90)
plt.title("Class Distribution")
plt.tight_layout()
plt.show()

# Histogram shows distribution of a numerical feature.
plt.figure(figsize=(6, 4))
plt.hist(measurements, bins=6, edgecolor="black")
plt.title("Distribution of Feature Values")
plt.xlabel("Feature value")
plt.ylabel("Frequency")
plt.tight_layout()
plt.show()

# Interpretation: compare bar heights for class balance; pie percentages show
# proportions; histogram reveals where numerical observations are concentrated.
