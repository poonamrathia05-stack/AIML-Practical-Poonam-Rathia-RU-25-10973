# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -5

# EXPERIMENT 29: Rule-based viral infection likelihood from supplied symptoms
# Scenario from the syllabus: Fever=Yes, Cough=Yes, Fatigue=Yes,
# COVID test=Not Available, Blood report=Pending.
# This is an educational symptom-rule demonstration, NOT a medical diagnosis.

def assess_viral_likelihood(fever, cough, fatigue, covid_test, blood_report):
    symptoms = sum([fever, cough, fatigue])
    if symptoms == 3:
        likelihood = "Higher symptom-based suspicion"
    elif symptoms == 2:
        likelihood = "Moderate symptom-based suspicion"
    elif symptoms == 1:
        likelihood = "Some symptoms present"
    else:
        likelihood = "Few listed symptoms"
    # Missing/pending tests must not be treated as positive or negative.
    if covid_test == "Not Available" or blood_report == "Pending":
        test_status = "Laboratory confirmation unavailable/pending"
    else:
        test_status = "Review test results with a qualified clinician"
    return likelihood, test_status

if __name__ == "__main__":
    result = assess_viral_likelihood(
        fever=True, cough=True, fatigue=True,
        covid_test="Not Available", blood_report="Pending")
    print("Symptoms: Fever=Yes, Cough=Yes, Fatigue=Yes")
    print("COVID test: Not Available; Blood report: Pending")
    print("Assessment:", result[0])
    print("Test status:", result[1])
    print("This program cannot diagnose infection. Seek medical advice for concerns.")
