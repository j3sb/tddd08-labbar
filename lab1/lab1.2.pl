% exercise 1.2
edge(a, b).
edge(a, c).
edge(b, c).
edge(c, d).
edge(c, e).
edge(d, h).
edge(d, f).
edge(e, f).
edge(e, g).
edge(f, g).

path(A, A).
path(A, C):-
    edge(A, B),
    path(B, C).

path(A, A, [A]).
path(A, C, [A|As]):-
    edge(A, B),
    path(B, C, As).

npath(A, C, N):-
    path(A, C, P),
    length(P, L),
    dec(L, N).

dec(N1, N2):-
    N2 is N1-1.
