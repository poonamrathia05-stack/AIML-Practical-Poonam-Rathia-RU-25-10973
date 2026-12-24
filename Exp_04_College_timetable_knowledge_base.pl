% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -1

% EXPERIMENT 4: College timetable knowledge base
% Queries:
% ?- faculty_subject(mr_sharma, Subject).
% ?- subject_room(ai, Room).
% ?- class_at(monday, 10, Subject, Faculty, Room).
% ?- faculty_timetable(mrs_verma, Day, Time, Subject, Room).

% timetable(Day, StartHour, Subject, Faculty, Room).
timetable(monday, 9, java, mr_sharma, lab1).
timetable(monday, 10, ai, mrs_verma, room202).
timetable(tuesday, 9, python, mr_mehta, lab2).
timetable(tuesday, 11, data_structures, mr_sharma, room105).
timetable(wednesday, 10, ai, mrs_verma, room202).
timetable(thursday, 12, python, mr_mehta, lab2).
timetable(friday, 9, java, mr_sharma, lab1).

faculty_subject(Faculty, Subject) :- timetable(_, _, Subject, Faculty, _).
subject_room(Subject, Room) :- timetable(_, _, Subject, _, Room).
class_at(Day, Time, Subject, Faculty, Room) :-
    timetable(Day, Time, Subject, Faculty, Room).
faculty_timetable(Faculty, Day, Time, Subject, Room) :-
    timetable(Day, Time, Subject, Faculty, Room).
