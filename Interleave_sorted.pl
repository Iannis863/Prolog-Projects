interleave_sorted([], L, L).             % If the first list is empty, result is the second
interleave_sorted(L, [], L).             % If the second list is empty, result is the first

interleave_sorted([H1|T1], [H2|T2], [H1|R]) :-
    H1 < H2,                             % If H1 is smaller, keep it
    interleave_sorted(T1, [H2|T2], R).

interleave_sorted([H1|T1], [H2|T2], [H2|R]) :-
    H2 < H1,                             % If H2 is smaller, keep it
    interleave_sorted([H1|T1], T2, R).

interleave_sorted([H|T1], [H|T2], [H|R]) :-  
    interleave_sorted(T1, T2, R).   % If both are equal, keep one and continue with both tails

/*
interleave_sorted([1,3,5], [2,3,4,6], R). 1 < 2, R = [1,2,3,4,5,6].
interleave_sorted([3,5], [2,3,4,6], R). 2 < 3, R = [2,3,4,5,6].
interleave_sorted([3,5], [3,4,6], R).  3 = 3, R = [3,4,5,6].
interleave_sorted([5], [4,6], R). 4 < 5, R = [4,5,6].
interleave_sorted([5], [6], R). 5 < 6, R = [5,6].
interleave_sorted([], [6], R). R = [6].
*/