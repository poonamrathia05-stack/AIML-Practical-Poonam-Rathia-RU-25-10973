% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -1

% EXPERIMENT 1: Student-Course Knowledge Base
% Aim: Demonstrate facts, predicates, rules (clauses), and goals in Prolog.
% Example queries (type at the ?- prompt):
% ?- enrolled(poonam, java).
% ?- enrolled(Student, python).
% ?- studies_together(poonam, ritesh).

% FACTS: information stored in the knowledge base.
student(poonam).
student(ritesh).
student(anjali).
course(java).
course(python).
course(ai).
enrolled(poonam, java).
enrolled(poonam, ai).
enrolled(ritesh, java).
enrolled(anjali, python).

% RULE: a student studies a course if they are enrolled in it.
studies(Student, Course) :- enrolled(Student, Course).

% RULE: two different students study together if enrolled in same course.
studies_together(S1, S2) :-
    enrolled(S1, Course),
    enrolled(S2, Course),
    S1 \= S2.

% GOAL examples:
% enrolled(poonam, java).       -> true
% enrolled(ritesh, python).     -> false
% studies_together(poonam, ritesh). -> true
