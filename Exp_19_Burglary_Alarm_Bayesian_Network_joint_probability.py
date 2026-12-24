# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -4

# EXPERIMENT 19: Burglary-Alarm Bayesian Network - joint probability
# Network: Burglary (B), Earthquake (E) -> Alarm (A).
# JohnCalls (J) and MaryCalls (M) depend on Alarm.
# Query/example: calculate P(B, not E, A, J, M).

# Conditional probability tables (illustrative standard textbook values).
P_B = 0.001
P_E = 0.002
P_A_given_BE = {(True, True): 0.95, (True, False): 0.94,
                (False, True): 0.29, (False, False): 0.001}
P_J_given_A = {True: 0.90, False: 0.05}
P_M_given_A = {True: 0.70, False: 0.01}

def joint_probability(b, e, a, j, m):
    """Compute a complete assignment's joint probability by chain rule."""
    p_b = P_B if b else 1 - P_B
    p_e = P_E if e else 1 - P_E
    p_a = P_A_given_BE[(b, e)] if a else 1 - P_A_given_BE[(b, e)]
    p_j = P_J_given_A[a] if j else 1 - P_J_given_A[a]
    p_m = P_M_given_A[a] if m else 1 - P_M_given_A[a]
    return p_b * p_e * p_a * p_j * p_m

if __name__ == "__main__":
    result = joint_probability(True, False, True, True, True)
    print("P(Burglary, no Earthquake, Alarm, John calls, Mary calls) =")
    print(f"{result:.10f}")
