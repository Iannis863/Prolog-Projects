arrange(Acc, All, K, R).
arrange(,,0,[]).
arrange(Acc,All,1,[H|Acc]) :-
    member(H,All),
    \+member(H,Acc).
arrange(Acc,All,K,R) :-
    member(H,All),
    \+member(H,Acc),
    R is K-1,
    arrange([H|Acc],All,K,R).
mountain(,,_,0,[]).
mountain([H|T],All,asc,1,[H1,H|T]) :-
    member(H1, All),
    \+member(H1,[H|T]),
    H1<H.
mountain([H|T],All,asc,K,[H1,H|T]) :-
    member(H1,All),
    \+member(H1,[H|T]),
    H1>H,
    K1 is K-1,
    mountain([K1,H|T],All,Asc,K1,[H1,H|T]).
mountain([H|T],All,asc,K,[H1,H|T]) :-
    member(H1,All),
    \+member(H1,[H|T]),
    H1<H,
    K1 is K-1,
    mountain([H1,H|T],All,desc,K1,[H1,H|T]).
mountain([H|T],All,desc,K,[H1,H|T]) :-
    member(H1,All),
    \+member(H1,[H|T]),
    H1<H,
    K1 is K-1,
    mountain([H1,H|T],All,desc,K1,[H1,H|T]).
mountain([],All,asc,K,[H]) :-
    member(H,All),
    K1 is K-1,
    mountain([H],All,asc,K1,[R]).
all_mountains(All) :-
    length(All,N),
    between(3,N,K),
    mountain([],All,asc,K,R),
    write(R),
    nl,
    fail.
