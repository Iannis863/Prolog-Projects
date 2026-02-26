elimIncreasing([],[]).
elimIncreasing([H],[H]).
elimIncreasing([H1,H2],[]):- H1 < H2.
elimIncreasing([H1,H2,H3|T],R):- H1 < H2, H2 >= H3, elimIncreasing([H3|T],R).
elimIncreasing([H1,H2,H3|T],R):- H1 < H2, H2 < H3, elimIncreasing([H2,H3|T],R).
elimIncreasing([H1,H2|T],[H1|R]):- H1 >= H2, elimIncreasing([H2|T],R).