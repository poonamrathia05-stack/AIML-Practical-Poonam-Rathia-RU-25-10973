# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -4

# EXPERIMENT 23: Student exam performance prediction
# Estimate pass probability using attendance and internal marks.
# Query/example: predict_performance(85, 32)
# This is an illustrative scoring model, not a validated prediction system.

def predict_performance(attendance, internal_marks):
    if not 0 <= attendance <= 100:
        raise ValueError("Attendance must be 0..100.")
    if not 0 <= internal_marks <= 40:
        raise ValueError("Internal marks must be 0..40.")
    # Weighted score: attendance contributes 30%, internal marks 70%.
    normalized_internal = (internal_marks / 40) * 100
    score = 0.30 * attendance + 0.70 * normalized_internal
    # Convert score to a simple probability-like value for demonstration.
    probability = max(0.0, min(1.0, (score - 30) / 60))
    result = "Likely to pass" if probability >= 0.50 else "Needs improvement"
    return score, probability, result

if __name__ == "__main__":
    attendance, internal_marks = 85, 32
    score, probability, result = predict_performance(attendance, internal_marks)
    print("Attendance:", attendance, "%")
    print("Internal marks:", internal_marks, "/ 40")
    print(f"Combined score: {score:.2f}")
    print(f"Estimated pass likelihood: {probability:.2%}")
    print("Prediction:", result)
