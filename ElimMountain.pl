elimMountain([],[]).
elimMountain([H|T],R) :- is_list(H), is_mountain(H), elimMountain(T,R).
elimMountain([H|T],[H|R]) :- elimMountain(T,R).

