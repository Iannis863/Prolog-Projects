interleave_sublists([], []).

% If head is a list, merge it with the rest
interleave_sublists([H|T], Result) :-
    is_list(H),
    interleave_sublists(T, TailResult),
    interleave_sorted(H, TailResult, Result).

% If head is a single element, treat it as a one-element list
interleave_sublists([H|T], Result) :-
    \+ is_list(H),
    interleave_sublists(T, TailResult),
    interleave_sorted([H], TailResult, Result).

/*
interleave_sublists([1, [3,5], 2, [4,6]], R). R = [1,2,3,4,5,6].
interleave_sublists([[3,5], 2, [4,6]], R). R = [2,3,4,5,6].
interleave_sublists([2, [4,6]], R). R = [2,4,6].
interleave_sublists([[4,6]], R). R = [4,6].
interleave_sublists([], R). R = [].
*/