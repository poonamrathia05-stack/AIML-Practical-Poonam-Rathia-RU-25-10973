% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -2

% EXPERIMENT 9: Hill Climbing for numerical optimization
% Maximize f(X) = -(X-3)^2 + 9 over integer X in [0,6].
% Queries:
% ?- hill_climb(0, BestX, BestValue).
% ?- objective(3, Value).

objective(X, Value) :- Value is -((X-3)*(X-3)) + 9.

% Choose the best among current point and its valid immediate neighbours.
best_neighbour(X, Best) :-
    XLeft is X-1, XRight is X+1,
    findall(V-Y,
        ((Y=X, objective(Y,V));
         (Y=XLeft, Y>=0, Y=<6, objective(Y,V));
         (Y=XRight, Y>=0, Y=<6, objective(Y,V))),
        Candidates),
    keysort(Candidates, Sorted), last(Sorted, _-Best).

hill_climb(Start, BestX, BestValue) :-
    objective(Start, StartValue),
    climb(Start, StartValue, BestX),
    objective(BestX, BestValue).
climb(Current, CurrentValue, Best) :-
    best_neighbour(Current, Next), objective(Next, NextValue),
    (NextValue > CurrentValue -> climb(Next, NextValue, Best)
    ; Best = Current).
