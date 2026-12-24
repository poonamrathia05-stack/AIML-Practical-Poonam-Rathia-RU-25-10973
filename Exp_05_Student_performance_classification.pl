% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -1

% EXPERIMENT 5: Student performance classification
% Rules used in this sample: topper >= 75; average 50..74; fail < 50.
% Queries:
% ?- performance(poonam, Category).
% ?- topper(Student).
% ?- average_student(Student).
% ?- failed(Student).

marks(poonam, 92).
marks(ritesh, 68).
marks(anjali, 45).
marks(rahul, 75).
marks(neha, 50).

topper(Name) :- marks(Name, Score), Score >= 75.
average_student(Name) :- marks(Name, Score), Score >= 50, Score < 75.
failed(Name) :- marks(Name, Score), Score < 50.

performance(Name, topper) :- topper(Name).
performance(Name, average) :- average_student(Name).
performance(Name, fail) :- failed(Name).
