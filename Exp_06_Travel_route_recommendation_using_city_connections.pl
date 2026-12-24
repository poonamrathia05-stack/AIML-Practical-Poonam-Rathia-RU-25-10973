% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -1

% EXPERIMENT 6: Travel route recommendation using city connections
% Queries:
% ?- connected(delhi, jaipur).
% ?- route(delhi, goa, Path).
% ?- route(mumbai, delhi, Path).

% Direct road connections (undirected).
road(delhi, jaipur).
road(jaipur, ahmedabad).
road(ahmedabad, mumbai).
road(mumbai, goa).
road(delhi, lucknow).
road(lucknow, kolkata).
road(kolkata, goa).

connected(A, B) :- road(A, B).
connected(A, B) :- road(B, A).

% Find a simple route without visiting the same city twice.
route(Start, Goal, Path) :- travel(Start, Goal, [Start], Rev), reverse(Rev, Path).
travel(Goal, Goal, Visited, Visited).
travel(Current, Goal, Visited, Path) :-
    connected(Current, Next),
    \+ member(Next, Visited),
    travel(Next, Goal, [Next|Visited], Path).
