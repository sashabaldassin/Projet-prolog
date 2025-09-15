sommet(a).
sommet(b).
sommet(c).
sommet(d).
sommet(e).

arete(a, b).
arete(b, d).
arete(b, c).
arete(a, c).
arete(d, e).

taille(1).
taille(2).
taille(3). %ne sont plus necessaires
taille(4).
taille(5).
taille(6).

chemin_oriente(X,Y) :- sommet(X), sommet(Y), X==Y.
chemin_oriente(X,Y) :- sommet(X), sommet(Y), arete(X,Z), chemin_oriente(Z,Y). %Il existe un chemin (oriente) entre X et Y

chemin_oriente(X,Y,0) :- sommet(X), sommet(Y), X==Y.
chemin_oriente(X,Y,N) :- taille(N), N>0, sommet(X), sommet(Y), arete(X,Z), M is N-1, chemin_oriente(Z,Y,M). %Il existe un chemin (oriente) entre X et Y de taille N

chemin(X, Y) :- sommet(X), sommet(Y), X==Y.
chemin(X, Y) :- sommet(X), sommet(Y), cheminoriente(X, Y).
chemin(X, Y) :- sommet(X), sommet(Y), cheminoriente(Y, X). %Il existe un chemin (pas forcement oriente) entre X et Y

connecte(_, []).
connecte(X, [Y | Z]) :- sommet(X), sommet(Y), chemin(X, Y), connecte(X, Z). %Tout les sommets (de la liste) sont connectes avec X
