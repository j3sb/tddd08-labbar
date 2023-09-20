% middle(X,Xs)
% X is the middle element in the list Xs
middle(X, [X]).
middle(X, [First|Xs]) :-
    print("2"),print(First), print("-"), print(Xs), nl,
    middle(X, Middle),
    print("middle: "), print(Middle), nl,middle: "[_15136,_13518,_15170]
    sleep(1),
    append(Middle, [Last], Xs),
    print("appended"), print(Middle), print(Last), nl.

start:- middle(X, [a,b,c]).

% ordering 1
% works as expected finds middle and finds all lists with a in the middle.
% removes first and last element on each recursive iteration.

% middle(X, [X]).
% middle(X, [First|Xs]) :-
%     append(Middle, [Last], Xs),
%     middle(X, Middle).


% ordering 2
% finds the element because middle(X, _) is always true

% middle(X, [X]).
% middle(X, [First|Xs]) :-
%     middle(X, Middle),
%     append(Middle, [Last], Xs).


% % ordering 3
% middle(X, [First|Xs]) :-
%     append(Middle, [Last], Xs),
%     middle(X, Middle).
% middle(X, [X]).
% % ordering 4
% middle(X, [First|Xs]) :-
%     middle(X, Middle),
%     append(Middle, [Last], Xs).
% middle(X, [X]).
