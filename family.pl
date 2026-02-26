male(john).
male(paul).
male(peter).
male(bob).

female(susan).
female(mary).
female(alice).

parent(john, mary).
parent(john, paul).
parent(susan, mary).
parent(susan, paul).

parent(mary, alice).
parent(mary, bob).
parent(peter, alice).
parent(peter, bob).
``
father(X, Y) :-
    parent(X, Y),
    male(X).

mother(X, Y) :-
    parent(X, Y),
    female(X).

grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.
