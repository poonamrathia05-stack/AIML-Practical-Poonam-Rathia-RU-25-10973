% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -2

% EXPERIMENT 10: Blocks World AND Expert System for Fault Diagnosis
% The syllabus title asks for Blocks World; the description asks for an IF-THEN
% fault-diagnosis expert system. Both are included below.
% Blocks World queries:
% ?- valid_stack([on(c,b), on(b,a), on_table(a)]).
% ?- valid_stack([on(a,b), on(b,a), on_table(a)]).
% Diagnosis queries:
% ?- diagnose(car, battery).
% ?- diagnose(car, fuel_system).

% BLOCKS WORLD: each block must have one support and no block can support two blocks.
block(a). block(b). block(c).
valid_stack(Conditions) :-
    forall(member(on(X,Y), Conditions), (block(X), block(Y), X \= Y)),
    forall(member(on_table(X), Conditions), block(X)),
    no_support_cycle(Conditions),
    unique_top_blocks(Conditions).
no_support_cycle(Conditions) :-
    \+ (member(on(X,Y), Conditions), member(on(Y,X), Conditions)).
unique_top_blocks(Conditions) :-
    findall(X, member(on(X,_), Conditions), Tops), sort(Tops, Unique),
    length(Tops, N), length(Unique, N).

% EXPERT SYSTEM: symptom facts are supplied as query arguments.
diagnose(car, battery) :- symptom(no_start), symptom(dim_lights).
diagnose(car, fuel_system) :- symptom(engine_stalls), symptom(low_fuel).
diagnose(car, overheating) :- symptom(high_temperature), symptom(low_coolant).
symptom(no_start).
symptom(dim_lights).
symptom(engine_stalls).
symptom(low_fuel).
symptom(high_temperature).
symptom(low_coolant).
