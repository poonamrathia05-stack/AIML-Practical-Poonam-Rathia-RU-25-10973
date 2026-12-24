% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -1

% EXPERIMENT 3: List operations - append, reverse, member, length
% Queries:
% ?- append_lists([a,b], [c,d], R).
% ?- reverse_list([1,2,3,4], R).
% ?- search_member(3, [1,2,3,4]).
% ?- list_length([red,green,blue], N).

% Append two lists recursively.
append_lists([], L, L).
append_lists([H|T], L2, [H|R]) :- append_lists(T, L2, R).

% Reverse using an accumulator for efficiency.
reverse_list(L, R) :- reverse_acc(L, [], R).
reverse_acc([], Acc, Acc).
reverse_acc([H|T], Acc, R) :- reverse_acc(T, [H|Acc], R).

% Search for an element.
search_member(X, [X|_]).
search_member(X, [_|T]) :- search_member(X, T).

% Count list elements.
list_length([], 0).
list_length([_|T], N) :- list_length(T, N1), N is N1 + 1.
