%count(Element,List,Result)
count(_,[],0).
count(X,[X|T],R) :- count(X,T,R1), R is R1 + 1,!.
count(X,[_|T],R) :- count(X,T,R).

%elimUnique(List,Result)
elimUnique([],[]).
elimUnique([H|T],R) :- count(H,[H|T],1), elimUnique(T,R).
elimUnique([H|T],[H|R]) :- count(H,[H|T],C), C > 1, elimUnique(T,R).