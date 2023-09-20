% exercise 1.1
% 1
beautiful(ulrika).
% 2
beautiful(nisse).
rich(nisse).
% 3
rich(anne).
strong(anne).
% 4
strong(peter).
beautiful(peter).
% 5
kind(bosse).
strong(bosse).
% 6
like(X, Y):-
    man(X), woman(Y), beautiful(Y).

man(bosse).
man(nisse).
man(peter).
woman(ulrika).
woman(anne).
% 7
happy(X):-
    rich(X).
% 8
happy(X):-
    man(X), woman(Y), like(X, Y), like(Y, X).
% 9
happy(Y):-
    woman(Y), man(X), like(X, Y), like(Y, X).
% 10
like(nisse, Y):-
    woman(Y), like(Y, nisse).
% 11
like(peter, Y):-
    kind(Y).
% 12
like(ulrika, X):-
    man(X),
    rich(X), kind(X),
    like(X, ulrika).
like(ulrika, X):-
    man(X),
    beautiful(X), strong(X),
    like(X, ulrika).

% findall(X, happy(X), L), length(L, Count).
% like(X, Y).
% findall(X, like(X, ulrika), L), length(L, Count).
% i put the premise like at the end of the rules because it is the most complex one compared to rich or man etc...
