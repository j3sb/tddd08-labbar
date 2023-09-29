% get_id?
% set_id?
% eval_command?
% while not?
% finish b(E < E)... and not?
% finish eval_expr(E * E)...

id(I):- atom(I).
num(N):- integer(N).

b(tt, In).
b(E1 > E2, In):-
    eval_expr(E1, O1, In),
    eval_expr(E2, O2, In),
    O1 > O2.

not(ff, In).
not(E1 > E2, In):-
    eval_expr(E1, O1, In),
    eval_expr(E2, O2, In),
    O1 < O2.

eval_expr(num(N), num(N), In).
eval_expr(id(I), Out, In):- get_id(I, In, Out).
eval_expr(E + E, O, In):-
    eval_expr(E1, O1, In),
    eval_expr(E2, O2, In),
    O is O1 + O2.

eval_command(skip, In, In).
eval_command(set(I, E), In, Out):- 
    eval_expr(E, O, In),
    set_id(I, O, In, Out).
% idk
eval_command(if(B, Ct, _), In, Out):- b(B, In), eval_command(Ct, In, Out).
eval_command(if(B, _, Cf), In, Out):- not(B, In), eval_command(Cf, In, Out).

eval_command(while(B, C), In, Out):- b(B, In), eval_command(C, In, Out1), eval_command(while(B, C), Out1, Out).
eval_command(while(B, C), In, Out):- not(B, In). % ?


eval_command(seq(C1, C2)):- eval_command(C1, In, Out1), eval_command(C2, Out1, Out).

% [x=3]
% set(id(x), 99)
% [x=99, x=3]
% get_id will get the first instance of x=...
set_id(id(I), O, In, Out):- Out is [I=O|In]. % ???

get_id(I, [I|_], Out):- Out is I. % ???
get_id(I, [_|T], Out):- get_id(I, T, Out).

execute(In, P, Out):- eval_command(P, In, Out).
