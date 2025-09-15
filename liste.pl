head(X,[X | _ ]). %X est la tete de la liste

addhead(X,L,[X|L]). %On ajoute X à la tete de L

last(X,[X]).
last(X,[_| Y]) :- last(X,Y). %X est le dernier element de la liste

addlast (X , [] , [ X ]).
addlast (X , L , [ L | X ]). 

addlast2(X, [], [X]).
addlast2(X, [A|B], [A | Z]) :- addlast2(X, B, Z). %On ajoute X a la fin de la liste L

reverse([], []).
reverse([X|Y], L1) :- reverse(Y, L2), addlast2(X, L2, L1). %L1 est l'inverse de la liste de base
