# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -4

# EXPERIMENT 20: Uncertain reasoning with confidence factors / probability weights
# A rule contributes a confidence score; combined independent evidence is combined
# here using 1 - product(1 - confidence). This is a simple teaching model.

def combine_confidences(scores):
    """Combine confidence values in [0,1] using a simple noisy-OR formula."""
    if not scores:
        return 0.0
    if any(score < 0 or score > 1 for score in scores):
        raise ValueError("Confidence scores must be between 0 and 1.")
    remaining = 1.0
    for score in scores:
        remaining *= (1 - score)
    return 1 - remaining

# Rule evidence for the conclusion 'carry an umbrella'.
rules = {
    "dark_clouds": 0.70,
    "high_humidity": 0.50,
    "weather_alert": 0.90,
}
combined = combine_confidences(list(rules.values()))
print("Evidence confidence values:")
for rule, confidence in rules.items():
    print(f"{rule}: {confidence:.2f}")
print(f"Combined confidence: {combined:.3f}")
print("Decision:", "Carry an umbrella" if combined >= 0.60 else "No strong indication")
