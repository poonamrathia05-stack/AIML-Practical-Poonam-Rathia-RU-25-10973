% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -3

% EXPERIMENT 14: University elective course advisory expert system
% Queries:
% ?- recommend_course(poonam, Course).
% ?- recommend_course(ritesh, Course).

% Student interest and skill facts.
interest(poonam, artificial_intelligence).
interest(poonam, data_analysis).
interest(ritesh, web_development).
skill(poonam, python).
skill(ritesh, html).
skill(ritesh, javascript).

course(ai, artificial_intelligence, python).
course(data_science, data_analysis, python).
course(web_technology, web_development, html).
course(machine_learning, artificial_intelligence, python).

% Recommend when both the interest and prerequisite skill match.
recommend_course(Student, Course) :-
    interest(Student, Interest),
    skill(Student, Skill),
    course(Course, Interest, Skill).
