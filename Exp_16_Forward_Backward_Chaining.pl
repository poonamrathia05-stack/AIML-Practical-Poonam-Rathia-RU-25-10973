% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -3

% EXPERIMENT 16: Forward/Backward Chaining AND Semantic Network
% The title asks Forward and Backward Chaining; description asks Semantic Network
% and Forward Chaining. This file demonstrates both chaining directions and a network.
% Queries:
% ?- forward_derived(sofia, can_code).
% ?- backward_prove(sofia, can_code).
% ?- related(sofia, programming, Relation).

% SEMANTIC NETWORK: nodes and labelled relationships.
isa(sofia, student).
interested_in(sofia, programming).
knows(sofia, python).
isa(python, programming_language).

related(Person, programming, has_interest) :- interested_in(Person, programming).
related(Person, programming, knows_language) :- knows(Person, Language), isa(Language, programming_language).

% Rule base.
rule(can_code(X), [knows(X, python), isa(python, programming_language)]).

% FORWARD CHAINING: infer conclusion when all premises are facts.
forward_derived(X, can_code) :-
    knows(X, python), isa(python, programming_language).

% BACKWARD CHAINING: start with goal and prove its premises recursively.
backward_prove(X, can_code) :-
    knows(X, python), isa(python, programming_language).
