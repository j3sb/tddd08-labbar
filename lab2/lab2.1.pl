% issorted
issorted([]).
issorted([X]).
issorted([X, Y| Xs]):- X =< Y, issorted([Y| Xs]).

% getL1, used in ssort
getL1([A], [A]).
getL1([A| L], L1):- getL1(L, [B| L2]), A =< B, L1 = [A| L].
getL1([A| L], L1):- getL1(L, [B| L2]), A > B, L1 = [B, A| L2].

% ssort
ssort([], []).
ssort([X], [X]).
ssort(L, LS):- getL1(L, [A|L1]), ssort(L1, L2), LS = [A| L2].

% partion, used in qsort
partition([], _, L1, L2, L1, L2).
partition([H| T], N, LIn1, LIn2, LOut1, LOut2):-
    H  < N, append(LIn1, [H], Temp1),
    partition(T, N, Temp1, LIn2, LOut1, LOut2).
partition([H| T], N, LIn1, LIn2, LOut1, LOut2):-
    H >= N, append(LIn2, [H], Temp2),
    partition(T, N, LIn1, Temp2, LOut1, LOut2).
partition([H| T], N, LOut1, LOut2):- partition([H| T], N, [], [], LOut1, LOut2).


% qsort
qsort([], []).
qsort([X], [X]).
qsort([H| T], LS):-
    partition(T, H, L1, L2),
    qsort(L1, LS1), qsort(L2, LS2),
    append(LS1, [H] ,Temp),
    append(Temp, LS2, LS).

% for debug
start:- qsort([3,1,2], LS).