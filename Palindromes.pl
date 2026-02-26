palindromes([], []).
palindromes([H|T], [H|R]) :-
    \+ is_list(H),
    palindromes(T, R).
palindromes([H|T], [HR|R]) :-
    elim(H, HR),
    palindromes(T, R).

elim([], []).
elim([H|T], [H|R]) :-
    \+ is_palindrome(H),
    elim(T, R).
elim([H|T], R) :-
    is_palindrome(H),
    elim(T, R).

nrToList(0, []).
nrToList(N, [H|R]) :-
    H is N mod 10,
    N1 is N // 10,
    nrToList(N1, R).

is_palindrome(N) :-
    nrToList(N, L),
    reverse(L, LR),
    equals(LR, L).

equals([], []).
equals([H|T1], [H|T2]) :-
    equals(T1, T2).