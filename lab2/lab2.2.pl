% middle(X,Xs)
% X is the middle element in the list Xs

middle(X, [First|Xs]) :-
    middle(X, Middle),
    append(Middle, [Last], Xs),
    First. % remove last element
middle(X, [X]).

start:- middle(A, [a,b,c]).
    
% ordering 1
% middle(A, [a,b,c]).
% works as expected finds middle and finds all lists with a in the middle.
% removes first and last element on each recursive iteration.

% middle(a, X).
% starts with X = [a] then continues with [_,a,_]...

% middle(X, [X]).
% middle(X, [First|Xs]) :-
%     append(Middle, [Last], Xs),
%     middle(X, Middle).


% ordering 2
% middle(A, [a,b,c]).
% finds the element because middle(X, _) is always true. It then loops infinitely.

% middle(a, X).
% works because middle(X, middle) will match to rule 1 and continue to append.

% middle(X, [X]).
% middle(X, [First|Xs]) :-
%     middle(X, Middle),
%     append(Middle, [Last], Xs).


% % ordering 3
% middle(A, [a,b,c]).
% Works

% middle(a, X).
% starts with X = [_,a,_] then continues with [_,_,a,_,_] and
% skips X = [a] as the base case will never be run because dfs
% is stuck in an infinitely deep tree.

% middle(X, [First|Xs]) :-
%     append(Middle, [Last], Xs),
%     middle(X, Middle).
% middle(X, [X]).


% % ordering 4
% middle(A, [a,b,c]).
% calls middle(A, Middle) infinitely

% middle(a, X).
% calls middle(a, X) infinitely

% middle(X, [First|Xs]) :-
%     middle(X, Middle),
%     append(Middle, [Last], Xs).
% middle(X, [X]).
