# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -5

# EXPERIMENT 25: Rule-based loan approval prediction
# Educational example only. Real lending decisions require regulated, fair models.
# Query/example: approve_loan(720, 45000, 0.25)
# Arguments: credit score, annual income, debt-to-income ratio.

def approve_loan(credit_score, annual_income, debt_ratio):
    if not 300 <= credit_score <= 850:
        raise ValueError("Credit score must be 300..850.")
    if annual_income < 0 or not 0 <= debt_ratio <= 1:
        raise ValueError("Income must be non-negative and debt ratio 0..1.")
    # Transparent toy rules for demonstrating classification.
    if credit_score >= 700 and annual_income >= 30000 and debt_ratio <= 0.40:
        return "Approved"
    return "Not approved by sample rules"

if __name__ == "__main__":
    examples = [(720, 45000, 0.25), (610, 25000, 0.55), (760, 52000, 0.30)]
    for score, income, debt in examples:
        print(f"Score={score}, Income={income}, Debt ratio={debt:.0%}: "
              f"{approve_loan(score, income, debt)}")
