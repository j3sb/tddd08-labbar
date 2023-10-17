% dfs

% returns the number of missonaries or kanibals on the right side
right_side(N, O):- O is 3-N.

% left missonaries, left kanibals, side of boat.
% state(LM, LK, Side).

% is true if the missionaries don't get eaten
not_eaten(0, LK):- right_side(0, RM), right_side(LK, RK), RM >= RK.
not_eaten(3, LK):- 3 >= LK.
not_eaten(LM, LK):- LM >= LK, right_side(LM, RM), right_side(LK, RK), RM >= RK.


% the definition of a legal transition
% only missionaries
transition(state(LM, LK, left), state(New_LM, LK, right)):- LM >= 1, New_LM is LM - 1, not_eaten(New_LM, LK).
transition(state(LM, LK, left), state(New_LM, LK, right)):- LM >= 2, New_LM is LM - 2, not_eaten(New_LM, LK).

transition(state(LM, LK, right), state(New_LM, LK, left)):- right_side(LM, RM), RM >= 1, New_LM is LM + 1, not_eaten(New_LM, LK).
transition(state(LM, LK, right), state(New_LM, LK, left)):- right_side(LM, RM), RM >= 2, New_LM is LM + 2, not_eaten(New_LM, LK).

% only kanibals
transition(state(LM, LK, left), state(LM, New_LK, right)):- LK >= 1, New_LK is LK - 1, not_eaten(LM, New_LK).
transition(state(LM, LK, left), state(LM, New_LK, right)):- LK >= 2, New_LK is LK - 2, not_eaten(LM, New_LK).

transition(state(LM, LK, right), state(LM, New_LK, left)):- right_side(LK, RK), RK >= 1, New_LK is LK + 1, not_eaten(LM, New_LK).
transition(state(LM, LK, right), state(LM, New_LK, left)):- right_side(LK, RK), RK >= 2, New_LK is LK + 2, not_eaten(LM, New_LK).

% both 1 missonary and one kanibal
transition(state(LM, LK, left), state(New_LM, New_LK, right)):- LM >= 1, LK >= 1, New_LK is LK - 1, New_LM is LM - 1, not_eaten(LM, New_LK).

transition(state(LM, LK, right), state(New_LM, New_LK, left)):- right_side(LM, RM), right_side(LK, RK), RK >= 1, RM >= 1, New_LK is LK + 1, New_LM is LK + 1, not_eaten(New_LM, New_LK).

% the actual dfs search
search(Initial, Goal):- dfs(Initial, Goal, [], Path), print(Path).

dfs(Initial, Initial, InPath, [Initial| InPath]).
dfs(Initial, Goal, InPath, OutPath):- transition(Initial, NextState), \+ member(NextState, InPath), dfs(NextState, Goal, [Initial|InPath], OutPath).


% search(state(3,3,left), state(0,3,_)).

% output:
% [state(0,3,left),state(0,2,right),state(2,2,left),state(1,1,right),state(3,1,left),state(3,0,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(1,1,right),state(3,1,left),state(3,0,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(0,3,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(1,1,right),state(3,1,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(1,1,right),state(3,1,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(0,3,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(2,1,right),state(3,2,left),state(3,1,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(1,1,right),state(3,1,left),state(3,0,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(1,1,right),state(3,1,left),state(3,0,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(0,3,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(3,0,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(1,1,right),state(3,1,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(1,1,right),state(3,1,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(0,3,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(0,1,right),state(1,1,left),state(2,0,right),state(3,1,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,2,right),state(2,2,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% [state(0,3,left),state(0,1,right),state(0,3,left),state(0,2,right),state(2,2,left),state(2,1,right),state(3,2,left),state(2,2,right),state(3,3,left)]
% true ;
% false.