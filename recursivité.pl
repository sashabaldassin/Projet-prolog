pair(0).
pair(N) :- N>0, M is N-2, pair(M). %M est pair

fact(0,1).
fact(N,R) :- N>0, M is N - 1, fact(M,B), R is N*B. %R est le resultat de factoriel N

somme(1,1).
somme(N,R):- N>1, M is N-1, somme(M,B), R is N+B. %R est le resultat de la somme des N premiers entiers

f(1,1).
f(2,1).
f(N,R) :- N>2, M is N-1, X is N-2, f(M,C), f(X,D), R is C+D. %R est le resultat de la suite de fibonacci au N-ieme terme

a(0,N,R) :- N>=0, R is N+1.
a(M,0,R) :- M>0, X is M-1, a(X,1,R).
a(M,N,R) :- M>0, N>0, X is M-1, Y is N-1, a(M,Y,B), a(X,B,R). %R est le resultat de la fonction ackerman avec M et N comme parametres
