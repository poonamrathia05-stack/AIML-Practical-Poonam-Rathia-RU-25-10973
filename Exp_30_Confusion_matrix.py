# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -5

# EXPERIMENT 30: Confusion matrix and classification evaluation metrics
# Calculates Accuracy, Precision, Recall, and F1-score from TP, TN, FP, FN.

def classification_metrics(tp, tn, fp, fn):
    total = tp + tn + fp + fn
    if min(tp, tn, fp, fn) < 0:
        raise ValueError("Confusion matrix counts cannot be negative.")
    if total == 0:
        raise ValueError("At least one observation is required.")
    accuracy = (tp + tn) / total
    precision = tp / (tp + fp) if tp + fp else 0.0
    recall = tp / (tp + fn) if tp + fn else 0.0
    f1 = (2 * precision * recall / (precision + recall)
          if precision + recall else 0.0)
    return accuracy, precision, recall, f1

if __name__ == "__main__":
    # Example confusion matrix counts.
    TP, TN, FP, FN = 40, 50, 5, 5
    print("Confusion Matrix")
    print("                 Predicted Positive  Predicted Negative")
    print(f"Actual Positive       {TP:>5}                 {FN:>5}")
    print(f"Actual Negative       {FP:>5}                 {TN:>5}")
    accuracy, precision, recall, f1 = classification_metrics(TP, TN, FP, FN)
    print(f"\nAccuracy : {accuracy:.4f} ({accuracy:.2%})")
    print(f"Precision: {precision:.4f}")
    print(f"Recall   : {recall:.4f}")
    print(f"F1-score : {f1:.4f}")
