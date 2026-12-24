% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -2

% EXPERIMENT 7: Breadth First Search (BFS) shortest path in an unweighted graph
% Queries:
% ?- bfs_shortest_path(a, f, Path).
% ?- bfs_shortest_path(a, e, Path).

edge(a,b). edge(a,c). edge(b,d). edge(c,d). edge(c,e). edge(d,f). edge(e,f).
connected(X,Y) :- edge(X,Y).
connected(X,Y) :- edge(Y,X).

% Queue stores paths in reverse order. BFS explores shortest paths first.
bfs_shortest_path(Start, Goal, Path) :-
    bfs([[Start]], Goal, RevPath), reverse(RevPath, Path).
bfs([[Goal|Rest]|_], Goal, [Goal|Rest]).
bfs([[Current|Rest]|Queue], Goal, Path) :-
    findall([Next,Current|Rest],
        (connected(Current,Next), \+ member(Next,[Current|Rest])), NewPaths),
    append(Queue, NewPaths, UpdatedQueue),
    bfs(UpdatedQueue, Goal, Path).
