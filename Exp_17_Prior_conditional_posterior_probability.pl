% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -3

% EXPERIMENT 17: Prior/conditional/posterior probability AND legal eligibility
% The description also asks for a rule-based eligibility checker.
% Probability query: ?- bayes_posterior(0.01, 0.90, 0.05, P).
% Eligibility queries: ?- eligible_to_vote(20, yes).
% ?- eligible_to_drive(17, yes).

% Bayes' theorem: P(D|+) = P(+|D)P(D) / P(+).
% Inputs: Prior P(D), likelihood P(+|D), false-positive P(+|not D).
bayes_posterior(Prior, Likelihood, FalsePositive, Posterior) :-
    Numerator is Likelihood * Prior,
    Evidence is Numerator + FalsePositive * (1-Prior),
    Evidence > 0,
    Posterior is Numerator / Evidence.

% Example prior and conditional probability facts.
prior_disease(0.01).
prob_positive_given_disease(0.90).
prob_positive_given_no_disease(0.05).
example_posterior(P) :-
    prior_disease(Pr), prob_positive_given_disease(L),
    prob_positive_given_no_disease(F), bayes_posterior(Pr,L,F,P).

% Simple illustrative eligibility rules (local legal requirements can vary).
eligible_to_vote(Age, yes) :- Age >= 18.
eligible_to_vote(Age, no) :- Age < 18.
eligible_to_drive(Age, yes) :- Age >= 18.
eligible_to_drive(Age, no) :- Age < 18.
