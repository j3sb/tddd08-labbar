% union

% union([a,b,c], [d,e,f], O).
% O = [a, b, c, d, e, f] 
% false.

% union([a,b,c], [b,c,d], O).
% O = [a, b, c, d] 
% false.

% append the smallest element according to prologs order and then skip it. If they are equal we skip both the one in A and B.

union(A, B, O):- u_helper(A, B, [], O).

u_helper([], B, In, O):- append(In, B, O).
u_helper(A, [], In, O):- append(In, A, O).
u_helper([A|As], [B|Bs], In, O):- A @< B, append(In, [A], O1), u_helper(As, [B|Bs], O1, O).
u_helper([A|As], [B|Bs], In, O):- A @> B, append(In, [B], O1), u_helper([A|As], Bs, O1, O).
u_helper([A|As], [B|Bs], In, O):- A == B, append(In, [A], O1), u_helper(As, Bs, O1, O).


% intersection

% intersection([a,c], [b,c], O).
% O = [c] ;
% false.


% intersection([a,c,d,e], [b,c,e], O).
% O = [c, e] ;
% false.

% if the elements are the same, prepend it to the solution. Then set as tail the solution to the subproblem.

intersection([], [], []).
intersection([_|_], [], []).
intersection([], [_|_], []).
intersection([A|As], [B|Bs], [A|O]):- A == B, intersection(As, Bs, O).
intersection([A|As], [B|Bs], O):- A @< B, intersection(As, [B|Bs], O).
intersection([A|As], [B|Bs], O):- A @> B, intersection([A|As], Bs, O).

% powerset

% powerset([a,b], O).
% O = [[], [a], [a, b], [b]].

% powerset([a,b,c], O).
% O = [[], [a], [a, b], [a, b, c], [a, c], [b], [b, c], [c]] ;
% false.

% powerset([a,b,c,d], O).
% O = [[], [a], [a, b], [a, b, c], [a, b, c, d], [a, b, d], [a, c], [a|...], [...|...]|...] ;
% false.

% powerset([a,b,c,d,e], O).
% O = [[], [a], [a, b], [a, b, c], [a, b, c, d], [a, b, c|...], [a, b|...], [a|...], [...|...]|...] ;

% p_helper produces all the possible combinations of A by defining the properties of a combination:
% - all members in the solution must exist in 1 to 1 relation in the original list.
% - all elements are in order (so it is a set).
% - the length of the new set is less or equal to the length of the original set.

% then we use findall to group all solutions.

powerset(A, O):- findall(O1, p_helper(A, O1), O).

p_helper([], [[]]).
p_helper([X], [[], [X]]).
p_helper(A, O):- all_member_once(O, A), inorder(O). %, length(O, L1)., length(A, L2), L1 =< L2.

inorder([]).
inorder([A]). 
inorder([A, B|T]):- A @=< B, inorder([B|T]).

all_member_once([], L2).
all_member_once([L1|L1s], L2):- member(L1, L2), delete(L2, L1, L), all_member_once(L1s, L).
