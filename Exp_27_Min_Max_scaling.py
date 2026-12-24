# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -5

# EXPERIMENT 27: Min-Max scaling and standardization
# Min-Max: (x - min) / (max - min). Standard score: (x - mean) / std.

import math

def min_max_scale(values):
    low, high = min(values), max(values)
    if high == low:
        return [0.0 for _ in values]
    return [(value - low) / (high - low) for value in values]

def standardize(values):
    mean = sum(values) / len(values)
    variance = sum((x - mean) ** 2 for x in values) / len(values)
    std = math.sqrt(variance)
    if std == 0:
        return [0.0 for _ in values]
    return [(x - mean) / std for x in values]

if __name__ == "__main__":
    data = [10, 20, 30, 40, 50]
    print("Original data:", data)
    print("Min-Max scaled:", [round(x, 3) for x in min_max_scale(data)])
    print("Standardized:", [round(x, 3) for x in standardize(data)])
