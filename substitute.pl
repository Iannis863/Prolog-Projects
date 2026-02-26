substitute(_, _, [], []).
substitute(Old, New, [Old|T], [New|R]) :- %if we need to replace
    substitute(Old, New, T, R).           %recursion
substitute(Old, New, [H|T], [H|R]) :-     %if we do not replace
    H \= Old,                             %condition
    substitute(Old, New, T, R).           %recursion

/*
substitute(a, x, [a,b,a,c], R). R = [x,b,x,c]   - replace the head
substitute(a, x, [b,a,c], R).   R = [b,x,c]     - do not replace the head
substitute(a, x, [a,c], R).     R = [x,c]       - replace the head
substitute(a, x, [c], R).       R = [c]         - do not replace the head
substitute(a, x, [], R).        R = []          - base case
*/