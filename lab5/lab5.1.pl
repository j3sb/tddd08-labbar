:- use_module(clpfd).

% easy example
% container(a,2,2).
% container(b,4,1).
% container(c,2,2).
% container(d,1,1).

% on(a,d).
% on(b,c).
% on(c,d).

% ?- schedule(W, E, C, S).
% [1,0,1,3]
% W = E, E = 4,
% C = 16,
% S = [1, 0, 1, 3] .

% large example
container(aa, 2, 2). container(ab, 3, 2).
container(ac, 5, 5). container(ba, 6, 2).
container(bb, 1, 2). container(bc, 3, 3).
container(ca, 3, 2). container(cb, 5, 2).
container(cc, 2, 3).
on(aa, ba). on(ab, ba). on(ab, bb). on(ac, ba).
on(ac, bb). on(ac, bc). on(ba, ca). on(ba, cb).
on(bb, cb). on(bc, cb). on(bc, cc).

% ?- schedule(W, E, C ,S).
% [5,7,0,9,11,5,11,14,11]
% W = 6,
% E = 16,
% C = 96,
% S = [5, 7, 0, 9, 11, 5, 11, 14, 11] .


% StartTimes = [5, 7, 0, 9, 11, 5, 11, 14, 11] works
schedule(Workers, EndTime, Cost, StartTimes):-
    generateTasks(Tasks),
    getStartTimes(Tasks, StartTimes),
    
    getMaxValues(Tasks, MaxWorkers, MaxDuration),
    Workers in 1..MaxWorkers,         % upperbound on wokers
    % setUpperBoundStartTimes(StartTimes, MaxDuration), 
    StartTimes ins 0..MaxDuration,
    EndTime #=< MaxDuration,
    
    % getEndTime(Tasks, EndTime),  % define as the max endtime in tasks
    setMinEndTime(Tasks, EndTime),
    
    
    cumulative(Tasks, [limit(Workers)]), % find lowerbound on workers
    
    Cost #= Workers*EndTime,
    
    labeling([min(Cost)], [Cost|StartTimes]),
    writeln(StartTimes).
    % EndTime = LastStartTime + LasttAsk.time.

% sums workers and durations
getMaxValues([], 0, 0).
getMaxValues([task(_, D, _, W, _)|Ts], W_sum, D_sum):-
    getMaxValues(Ts, Ws, Ds),
    W_sum #= W + Ws,
    D_sum #= D + Ds.

% makes a list containing only the starttimes of tasks
getStartTimes([], []).
getStartTimes([task(S, _, _, _, _)|Tasks], [S|Ss]):-
    getStartTimes(Tasks, Ss).

% sets EndTime to be bigger than all the endtimes in tasks
setMinEndTime([], _).
setMinEndTime([task(_, _, E, _, _)|Tasks], EndTime):-
    EndTime #>= E,
    setMinEndTime(Tasks, EndTime).

% gets the largest end time in the tasks
getEndTime([task(_, _, E, _, _)], E).
getEndTime([task(_, _, E1, _, _)|Tasks], E1):-
    getEndTime(Tasks, E2),
    E1 #> E2.
getEndTime([task(_, _, E1, _, _)|Tasks], E2):-
    getEndTime(Tasks, E2),
    E1 #=< E2.

% sets upperbounds to all starttimes
setUpperBoundStartTimes([], UpperBound).
setUpperBoundStartTimes([St| StartTimes], UpperBound):-
    St #=< UpperBound,
    setUpperBoundStartTimes(StartTimes, UpperBound).

% generate tasks and uses generateHelper to set all the constraints
generateTasks(Tasks):-
    findall(task(S, D, E, W, I), container(I, W, D), Tasks), % generate tasks
    generateHelper(Tasks, Tasks). % set constraints

% sets constraints to the tasks
generateHelper([], _AllTasks).
generateHelper([task(S, D, E, C, I)|UnConstrained], AllTasks):-
    S #>= 0, % should be positive
    E #= S + D, % endtime = starttime + duration
    findall(Other, on(Other, I), Ons), % get all on
    setContraints(task(S, D, E, C, I), Ons, AllTasks), % generate constraints according to the containers that are on it.
    generateHelper(UnConstrained, AllTasks).

% sets the start time of a container to be bigger or equal the end time of the containers above it. 
setContraints(_T, _Ons, []).
setContraints(task(Su, Du, Eu, Cu, Iu), Ons, [task(So, Do, Eo, Co, On)|Tasks]):-
    member(On, Ons),
    Su #>= Eo,
    setContraints(task(Su, Du, Eu, Cu, Iu), Ons, Tasks).
setContraints(T, Ons, [task(S, D, E, C, On)|Tasks]):-
    \+ member(On, Ons),
    setContraints(T, Ons, Tasks).
