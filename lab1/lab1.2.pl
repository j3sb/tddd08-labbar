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

% returns true if there is a path between the first and second arugment.
% recusively tests if there is an edge between the first node and a subpath.
path(A, A).
path(A, C):-
    edge(A, B),
    path(B, C).

% same as above but also saves the path in a list.
path(A, A, [A]).
path(A, C, [A|As]):-
    edge(A, B),
    path(B, C, As).

% returns the number of edges needed to get to the destination
npath(A, C, N):-
    path(A, C, P),
    length(P, L),
    dec(L, N).

% decrements in put by 1. Used in npath
dec(N1, N2):-
    N2 is N1-1.


% tests
% path(a, g). true.
% path(c, a). false.

% path(a, g, P).
% P = [a, b, c, d, f, g] ;
% P = [a, b, c, e, f, g] ;
% P = [a, b, c, e, g] ;
% P = [a, c, d, f, g] ;
% P = [a, c, e, f, g] ;
% P = [a, c, e, g] ;
% false.

% path(c, a, P). false.

% npath(a, g, N).
% P = 5 ;
% P = 5 ;
% P = 4 ;
% P = 4 ;
% P = 4 ;
% P = 3 ;
% false.

% npath(c, a, N). false.