% issorted

% issorted([1,2,3,4]).
% true ;
% false.

% issorted([1,3,2]).
% false.

issorted([]).
issorted([X]).
issorted([X, Y| Xs]):- X =< Y, issorted([Y| Xs]).

% getL1, used in ssort.
% returns the same list but with the smallest element as the head.
getL1([A], [A]).
getL1([A| L], L1):- getL1(L, [B| L2]), A =< B, L1 = [A| L].
getL1([A| L], L1):- getL1(L, [B| L2]), A > B, L1 = [B, A| L2].

% ssort
% gets L1, gets the smallest element of the list and prepends it to the solution of the subproblem.

% ssort([1,3,2,4], O).
% O = [1, 2, 3, 4] ;
% false.

% ssort([5,4,3,2,2,1], O).
% O = [1, 2, 2, 3, 4, 5] ;
% false.

ssort([], []).
ssort([X], [X]).
ssort([X, Y|L], LS):- getL1([X,Y|L], [A|L1]), ssort(L1, L2), LS = [A| L2].

% partion, used in qsort
% outputs 2 lists where the first contains values less than N and the second one more or equal
% the base case is that if the input list is empty, then there is nothing to add to the partitions so we return them.
% else we check if the head of the input list is bigger or smaller than N and add it to the correct partition list for the recursive call.
partition([], _, L1, L2, L1, L2).
partition([H| T], N, LIn1, LIn2, LOut1, LOut2):-
    H  < N, append(LIn1, [H], Temp1),
    partition(T, N, Temp1, LIn2, LOut1, LOut2).
partition([H| T], N, LIn1, LIn2, LOut1, LOut2):-
    H >= N, append(LIn2, [H], Temp2),
    partition(T, N, LIn1, Temp2, LOut1, LOut2).
partition([H| T], N, LOut1, LOut2):- partition([H| T], N, [], [], LOut1, LOut2).


% qsort
% recursively qsort the partitions until no partitions can be made.

% qsort([1,3,2,4], O).
% O = [1, 2, 3, 4] ;
% false.

% qsort([5,4,3,2,2,1], O).
% O = [1, 2, 2, 3, 4, 5] ;
% false.

qsort([], []).
qsort([X], [X]).
qsort([H| T], LS):-
    partition(T, H, L1, L2),
    qsort(L1, LS1), qsort(L2, LS2),
    append(LS1, [H] ,Temp),
    append(Temp, LS2, LS).