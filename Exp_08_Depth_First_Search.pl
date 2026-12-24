% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -2

% EXPERIMENT 8: Depth First Search (DFS)
% Queries:
% ?- dfs_path(a, f, Path).
% ?- dfs_path(a, e, Path).

edge(a,b). edge(a,c). edge(b,d). edge(b,e). edge(c,f). edge(e,f).
connected(X,Y) :- edge(X,Y).
connected(X,Y) :- edge(Y,X).

dfs_path(Start, Goal, Path) :-
    dfs_visit(Start, Goal, [Start], RevPath), reverse(RevPath, Path).
dfs_visit(Goal, Goal, Visited, Visited).
dfs_visit(Current, Goal, Visited, Path) :-
    connected(Current, Next),
    \+ member(Next, Visited),
    dfs_visit(Next, Goal, [Next|Visited], Path).
