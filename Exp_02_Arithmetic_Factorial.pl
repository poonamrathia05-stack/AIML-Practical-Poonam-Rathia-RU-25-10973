% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -1

% EXPERIMENT 2: Arithmetic, Factorial and Fibonacci using recursion
% Queries:
% ?- add_numbers(10, 5, R).
% ?- subtract_numbers(10, 5, R).
% ?- multiply_numbers(10, 5, R).
% ?- divide_numbers(10, 2, R).
% ?- factorial(5, F).
% ?- fibonacci(7, F).
% ?- fibonacci_series(7, List).

add_numbers(A, B, R) :- R is A + B.
subtract_numbers(A, B, R) :- R is A - B.
multiply_numbers(A, B, R) :- R is A * B.
divide_numbers(_, 0, _) :- !, fail. % Division by zero is undefined.
divide_numbers(A, B, R) :- R is A / B.

% Base case: 0! = 1. Recursive case: N! = N * (N-1)!.
factorial(0, 1) :- !.
factorial(N, F) :-
    N > 0,
    N1 is N - 1,
    factorial(N1, F1),
    F is N * F1.

% Fibonacci: F(0)=0, F(1)=1.
fibonacci(0, 0) :- !.
fibonacci(1, 1) :- !.
fibonacci(N, F) :-
    N > 1,
    N1 is N - 1, N2 is N - 2,
    fibonacci(N1, F1), fibonacci(N2, F2),
    F is F1 + F2.

% Generate first N Fibonacci values (starting from 0).
fibonacci_series(N, List) :- N >= 0, fib_list(0, N, List).
fib_list(_, 0, []) :- !.
fib_list(I, N, [F|Rest]) :-
    fibonacci(I, F), I1 is I + 1, N1 is N - 1,
    fib_list(I1, N1, Rest).
