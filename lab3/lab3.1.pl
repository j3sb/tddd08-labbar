:- [scanner].
:- ['../lab2/lab2.3'].

% :- prolog_flag(toplevel_print_options, _,
%  [quoted(true),numbervars(true),portrayed(true),max_depth(100)]).


pgm(seq(C, Ps)) --> cmd(C), [;], pgm(Ps).
pgm(C) --> cmd(C).

cmd(skip) --> [skip].
cmd(set(I, E)) --> [id(I)], [:=], expr(E).
cmd(if(B, Pt, Pf)) --> [if], bool(B), [then], pgm(Pt), [else], pgm(Pf), [fi].
cmd(while(B, P)) --> [while], bool(B), [do], pgm(P), [od].

bool(E1 > E2) --> expr(E1), [>], expr(E2).

expr(F + E) --> factor(F), [+], expr(E).
expr(F) --> factor(F).

factor(T * F) --> term(T), [*], factor(F).
factor(T) --> term(T).

term(id(X)) --> [id(X)].
term(num(X)) --> [num(X)].


parse(Tokens, Out):-
    phrase(pgm(Out),Tokens,Rest),
    assertion( Rest == [] ).

run(In, String, Out):-
    scan_swi_prolog(String, Tokens), !,
    parse(Tokens, AbstStx), !,
    execute(In, AbstStx, Out).


% run([x=3], "y:=1; z:=0; while x>z do z:=z+1; y:=y*z od", O).
% O = [x=3, y=6, z=3].