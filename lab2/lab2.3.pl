% test: 
% execute([x=3], seq(set(y,num(1)),while(id(x) > num(1),seq(set(y, id(y) * id(x)),set(x, id(x) - num(1))))), O).
% O = [x=1, y=6] ;
% false.


id(I):- atom(I).
num(N):- integer(N).

% boolean expression
b(tt, _).
b(E1 > E2, In):-
    eval_expr(E1, num(O1), In),
    eval_expr(E2, num(O2), In),
    O1 > O2.

% boolean expression but negated
not(ff, _).
not(E1 > E2, In):-
    eval_expr(E1, num(O1), In),
    eval_expr(E2, num(O2), In),
    O1 =< O2.

% Arithmetic expressions
eval_expr(num(N), num(N), _In).
eval_expr(id(I), Out, In):- get_id(I, In, Out).
eval_expr(E1 + E2, num(O), In):-
    eval_expr(E1, num(O1), In),
    eval_expr(E2, num(O2), In),
    O is O1 + O2.


eval_expr(E1 - E2, num(O), In):-
    eval_expr(E1, num(O1), In),
    eval_expr(E2, num(O2), In),
    O is O1 - O2.


eval_expr(E1 * E2, num(O), In):-
    eval_expr(E1, num(O1), In),
    eval_expr(E2, num(O2), In),
    O is O1 * O2.


eval_expr(E1 / E2, num(O), In):-
    eval_expr(E1, num(O1), In),
    eval_expr(E2, num(O2), In),
    O is O1 / O2.

% Commands
eval_command(skip, In, In).
eval_command(set(I, E), In, Out):- 
    eval_expr(E, O, In),
    set_id(I, O, In, Out).

eval_command(if(B, Ct, _), In, Out):- b(B, In), eval_command(Ct, In, Out).
eval_command(if(B, _, Cf), In, Out):- not(B, In), eval_command(Cf, In, Out).

eval_command(while(B, C), In, Out):- b(B, In), eval_command(C, In, Out1), eval_command(while(B, C), Out1, Out).
eval_command(while(B, _C), In, In):- not(B, In).

eval_command(seq(C1, C2), In, Out):- eval_command(C1, In, Out1), eval_command(C2, Out1, Out).


set_id(I, num(O), [I=_X|T], [I=O|T]). % replace existing id
set_id(I, num(O), [], [I=O]). % append if id doesn't exist yet
set_id(I, N, [J=X|T], [J=X|Out]):- dif(I, J), set_id(I, N, T, Out). % iterate through the list

% retrieves the value of the id
get_id(I, [I=X|_], num(X)).
get_id(I, [_|T], Out):- get_id(I, T, Out).

execute(In, P, Out):- eval_command(P, In, Out).
