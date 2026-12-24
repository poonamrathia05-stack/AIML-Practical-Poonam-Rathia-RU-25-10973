% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -2

% EXPERIMENT 11: Water Jug Problem AND Tic-Tac-Toe game agent
% The experiment title requests Water Jug; the description requests Tic-Tac-Toe.
% WATER JUG (4-litre and 3-litre jugs, target 2 litres in first jug).
% Query: ?- water_jug_solution(Path).

% State is state(Jug4, Jug3). Actions: fill, empty, pour.
move(state(X,Y), state(4,Y), fill4) :- X < 4.
move(state(X,Y), state(X,3), fill3) :- Y < 3.
move(state(X,Y), state(0,Y), empty4) :- X > 0.
move(state(X,Y), state(X,0), empty3) :- Y > 0.
move(state(X,Y), state(X1,Y1), pour4to3) :-
    X > 0, Y < 3, Transfer is min(X,3-Y), X1 is X-Transfer, Y1 is Y+Transfer.
move(state(X,Y), state(X1,Y1), pour3to4) :-
    Y > 0, X < 4, Transfer is min(Y,4-X), X1 is X+Transfer, Y1 is Y-Transfer.
water_jug_solution(Path) :- jug_search([state(0,0)], Rev), reverse(Rev, Path).
jug_search([state(2,_)|Visited], Visited) :- !.
jug_search([Current|Visited], Path) :-
    move(Current, Next, _), \+ member(Next,[Current|Visited]),
    jug_search([Next,Current|Visited], Path).

% TIC-TAC-TOE board is a list of 9 cells: x, o, or e (empty).
% Query: ?- winner([x,x,x,e,o,e,o,e,e], Who).
% Query: ?- winning_move([x,x,e,o,o,e,e,e,e], x, Board).
winning_line(B, P) :- member([A,C,D], [[1,2,3],[4,5,6],[7,8,9],
 [1,4,7],[2,5,8],[3,6,9],[1,5,9],[3,5,7]]),
 nth1(A,B,P), nth1(C,B,P), nth1(D,B,P).
winner(Board, Player) :- winning_line(Board, Player).
winning_move(Board, Player, NewBoard) :-
    nth1(Pos, Board, e), replace_nth(Board, Pos, Player, NewBoard),
    winner(NewBoard, Player).
replace_nth([_|T],1,X,[X|T]).
replace_nth([H|T],N,X,[H|R]) :- N>1, N1 is N-1, replace_nth(T,N1,X,R).
