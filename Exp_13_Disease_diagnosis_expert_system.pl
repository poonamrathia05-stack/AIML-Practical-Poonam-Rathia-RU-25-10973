% Name - Poonam Rathia
% ERP Id- RU-25-10973
% Unit -3

% EXPERIMENT 13: Disease diagnosis expert system AND Blocks World
% The title asks for disease diagnosis; the description asks for Blocks World.
% DIAGNOSIS queries:
% ?- diagnosis(fever, cough, body_pain, Disease).
% ?- diagnosis(no_fever, cough, no_body_pain, Disease).
% BLOCKS WORLD query: ?- blocks_valid([on(c,b),on(b,a),on_table(a)]).

% Rule-based illustrative diagnosis (not medical advice).
diagnosis(fever,cough,body_pain,possible_flu).
diagnosis(fever,cough,no_body_pain,possible_respiratory_infection).
diagnosis(no_fever,cough,no_body_pain,common_cold_possible).
diagnosis(_,_,_,insufficient_symptoms).

% Blocks World facts and state validation.
block(a). block(b). block(c).
blocks_valid(State) :-
 forall(member(on(X,Y),State),(block(X),block(Y),X\=Y)),
 forall(member(on_table(X),State),block(X)),
 \+ (member(on(X,Y),State),member(on(Y,X),State)).
