% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -2

% EXPERIMENT 12: Game-playing agent AND Water Jug state-space search
% The title asks for an adversarial-search game agent; description asks for Water Jug.
% WATER JUG query: ?- solve_jugs(States).
% GAME AGENT query: ?- choose_move([x,x,e,o,o,e,e,e,e], x, Position).

% Water jug: capacities 4 and 3; goal is exactly 2 litres in the 4-litre jug.
transition(s(X,Y), s(4,Y)) :- X<4.
transition(s(X,Y), s(X,3)) :- Y<3.
transition(s(X,Y), s(0,Y)) :- X>0.
transition(s(X,Y), s(X,0)) :- Y>0.
transition(s(X,Y), s(X1,Y1)) :- X>0,Y<3,T is min(X,3-Y),X1 is X-T,Y1 is Y+T.
transition(s(X,Y), s(X1,Y1)) :- Y>0,X<4,T is min(Y,4-X),X1 is X+T,Y1 is Y-T.
solve_jugs(States) :- jug_bfs([[s(0,0)]], Rev), reverse(Rev,States).
jug_bfs([[s(2,_)|Rest]|_], [s(2,_)|Rest]).
jug_bfs([[S|Rest]|Queue], Path) :-
 findall([N,S|Rest],(transition(S,N),\+member(N,[S|Rest])),Children),
 append(Queue,Children,Q2),jug_bfs(Q2,Path).

% Tic-Tac-Toe simple agent: select a move that immediately wins; otherwise first empty.
% Board positions: 1 2 3 / 4 5 6 / 7 8 9; e means empty.
choose_move(Board, Player, Position) :-
 nth1(Position,Board,e), replace_cell(Board,Position,Player,New),
 has_won(New,Player), !.
choose_move(Board, _, Position) :- nth1(Position,Board,e), !.
replace_cell([_|T],1,X,[X|T]).
replace_cell([H|T],N,X,[H|R]) :- N>1,N1 is N-1,replace_cell(T,N1,X,R).
has_won(B,P) :- member([A,C,D],[[1,2,3],[4,5,6],[7,8,9],[1,4,7],[2,5,8],[3,6,9],[1,5,9],[3,5,7]]),nth1(A,B,P),nth1(C,B,P),nth1(D,B,P).
