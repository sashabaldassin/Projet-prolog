# ++TP Logique++

---
---
---

## ++1. Requête et base de connaissances++

### 1. *Introduction*

Dans cette partie nous utiliserons la base de connaissances [boit.pl](boit.pl)

_++__Question 1:__ D’après ce qui est écrit dans le fichier, est-il vrai que Vincent boit de la vodka ?++_
Oui, il est vrai que Vincent boit de la vodka. En effet, comme tout ce qui est écrit dans le fichier est vrai, la ligne 8 ```boit(vincent, vodka).``` confirme ce fait.

_++__Question 2:__ Dans l’interpréteur (à droite), tapez ```boit(vincent, vodka).``` (attention au point !).
Quelle est la réponse ?++_
L'interpréteur nous renvoie ``true.``. Cela est bien en accord avec notre réponse à la question 1. En effet, l'interpréteur nous répond que l'affirmation poser (vincent boit de la vodka) est vraie.

_++__Question 3:__ D’après ce qui est écrit dans le fichier, est-il vrai qu’Otto boit de la vodka ?++_
Dans le fichier, il n'y a aucune ligne affirmant que Otto boit de la vodka. On suppose donc que c'est faux.

_++__Question 4__: Tapez ```boit(otto, vodka)```. et notez la réponse de l’interpréteur.++_
L'interpréteur nous renvoie ``false.``. En effet, comme nous l'avons vu dans la question précédente, il n'y a pas
l'information qu'Otto boit de la vodka. Donc, on considère qu'elle n'en boit pas.
Toutes les informations doivent être écrites dans le fichier.

_++__Question 5__: Ajoutez la ligne ```boit(otto, vodka).``` au fichier et retapez la commande boit(otto, vodka)..
La réponse de l’interpréteur a-t-elle changé ?++_
Cette fois, l'interpréteur nous renvoie ```true.```. Nous venons, en effet de rajouter l'information que Otto boit de la vodka.


_++__Question 6__: Tapez ```boit(X, eau).```, à quoi correspond la réponse de l’interpréteur ?
Tapez ; (plusieurs fois) pour avoir d’autres solutions.
Dans cette ligne, ```X``` représente une variable et eau une constante.
En Prolog toutes les variables commencent par une majuscule ou par \_. Une constante en
revanche est un nombre ou une chaîne de caractère commençant par une minuscule. Du coup,
boit est un prédicat d’arité 2. Enfin, un fait est un prédicat appliqué à des constantes ou des
variables.++_
L'interpréteur nous renvoie la liste des personnes buvant de l'eau.

**On obtient donc :**

```prolog
?- boit(X, eau).
X = abdoul ;
X = simon ;
X = otto.
```

Vu que X est une constante (commence par une majuscule), on pose la question: "Qui boit de l'eau"

_++__Question 7__: Tapez ```boit(simon, X).```, que donne l’interpréteur ?++_
Nous posons maintenant la question "Que boit simon".

**On obtient donc :**

```prolog
?- boit(simon, X).
X = eau ;
X = cafe ;
X = cafe.
```
On remarque que l'on obtient 2 fois "cafe" !
Cela est normal, dans notre fichier *boit.pl*, nous avons 2 fois la ligne ```boit(simon, cafe).```

_++__Question 8__: En prenant exemple sur boisson, donner l’implication logique et le prédicat personne qui détermine si ```X``` est une personne ou non.++_
On peut dire que X est une personne si elle peut boire une boisson Y (n'importe quelle boisson):
&forall; X, Y boit(Y, X) &RightArrow; Personne(Y)

**On a donc le prédicat personne suivant:**
```personne(X) :- boit(X, _).```

Lorsque l'on rentre, dans le terminal, la commande ```personne(X).``` on obtient la liste des personne présentes dans le fichier. Si une personne est présente plusieurs fois dans le fichier, son nom apparaitra plusieurs fois (une pour chaque ligne).
C'est pour cela que l'on obtient 2 fois "John":
```prolog
?- personne(X).
X = john ;
X = alice ;
X = john ;
X = bernard ;
X = coralie ;
X = vincent ;
X = alexey ;
X = alexey ;
X = dorotea ;
X = manon ;
X = melodie ;
X = otto ;
X = abdoul ;
X = elodie ;
X = caroline ;
X = simon ;
X = simon ;
X = simon ;
X = coralie ;
X = otto ;
X = abdoul ;
X = vincent ;
X = otto.
```

---

### 2. _La famille_
Dans cette partie nous utiliserons la base de connaissances [famille.pl](famille.pl)

Pour que la suite de cette sous partie soit plus facilement compréhensible, nous utiliserons la variable ```Z``` lorsque
l'on parle des petits enfants, ```Y```  pour les enfants, et ```X``` pour la génération "actuelle".

_++__Question 1 :__ Le prédicat ```mere(X, Y)``` signifiant « ```X``` est la mère de ```Y``` ».++_
Si Louise est une femme et qu'elle est un parent de Jules alors Louise est la mère de Jules.

**On peut écrire X est la mère de Y sous la forme de la modélisation logique:**

&forall; X, Y (parent(X, Y) &and; femme(X)) &RightArrow; mere(X, Y)

**De plus cette phrase peut s'écrire, sous forme de code prolog, comme:**

```prolog
mere(X, Y) :- parent(X, Y), femme(X).
```

_++__Question 2 :__ Les prédicats ```fils(X, Y)``` et ```fille(X, Y)```.++_

On considère que le prédicat ```fils(X, Y)``` se lit X est le fils de Y.

Si Louise est le parent de Jules qui est un homme alors Jules est le fils de Louise.

**On peut l'écrire sous la forme de la modélisation logique:**
&forall; X, Y (parent(X, Y) &and; homme(Y)) &RightArrow; fils(Y, X)

**De plus cette phrase peut s'écrire, sous forme de code prolog, comme:**
```prolog
fils(Y, X) :- parent(X, Y), homme(Y).
```

On considère que le prédicat ```fille(X, Y)``` se lit X est la fille de Y.

Si Louise est le parent de Claire qui est une femme alors Claire est la fille de Louise.

**On peut l'écrire sous la forme de la modélisation logique:**
&forall; X, Y (parent(X, Y) &and; femme(Y)) &RightArrow; fille(X, Y)

**De plus cette phrase peut s'écrire, sous forme de code prolog, comme:**
```prolog
fille(Y, X) :- parent(X, Y), femme(Y).
```

_++__Question 3 :__ Les prédicats ```grandpere(X, Y)``` et ```grandmere(X, Y)```.++_

On considère que le prédicat ```grandpere(X, Y)``` se lit X est le grand père de Y.

Si Xavier est le père de Frédéric et que Frédéric est un parent de Claire alors Xavier est le grand-père de Claire.

**On peut l'écrire sous la forme de la modélisation logique:**
&forall; X, Y &exist; Z (pere(X, Y) &and; parent(Y, Z)) &RightArrow; grandpere(X, Y)

**De plus cette phrase peut s'écrire, sous forme de code prolog, comme:**
```prolog
grandpere(X, Z) :- pere(X, Z), parent(Y, Z).
```

On considère que le prédicat ```grandmere(X, Y)``` se lit X est la grand mère de Y.

Si Mireille est la mère de Frédéric et que Frédéric est un parent de Claire alors Mireille est la grand-Mère de Claire.

**On peut l'écrire sous la forme de la modélisation logique:**

&forall; X, Y &exist; Z (mere(X, Y) &and; parent(Y, Z)) &RightArrow; grandmere(X, Y)

**De plus cette phrase peut s'écrire, sous forme de code prolog, comme:**

```prolog
grandmere(X, Z) :- mere(X, Y), parent(Y, Z).
```

_++__Question 4 :__ Les prédicats ```soeur(X, Y)``` et ```frere(X, Y)```.++_

On considère que le prédicat ```frere(X, Y)``` se lit X est le frère de Y.

Si Jules est le fils de Frédéric et Frédéric est le parent de Claire alors Jules est le frère de Claire.

**On peut l'écrire sous la forme de la modélisation logique:**

&forall; X, Y &exist; Z (fils(Y, X) &and; parent(X, Z)&and; Y&ne;Z) &RightArrow; frere(X, Y)

**De plus cette phrase peut s'écrire, sous forme de code prolog, comme:**

```prolog
frere(Y1, Y2) :- fils(Y1, X), parent(X, Y2), Y1\==Y2.
```

On considère que le prédicat ```soeur(X, Y)``` se lit X est la soeur de Y.

Si Claire est la fille de Frédéric et que Frédéric est le parent de Jules alors Claire est la soeur de Jules.

**On peut l'écrire sous la forme de la modélisation logique:**

&forall; X, Y &exist; Z (fille(Y, X) &and; parent(X, Z) &and; Y&ne;Z) &RightArrow; soeur(X, Y)

**De plus cette phrase peut s'écrire, sous forme de code prolog, comme:**

```prolog
soeur(Y1, Y2) :- fille(Y1, X), parent(X, Y2), Y1\==Y2.
```

_++__Question 5 :__ Les prédicats ```cousin(X, Y)``` et ```cousine(X, Y)```.++_
On considère que le prédicat ```cousin(X, Y)``` se lit X est le cousin de Y.

Si Frédéric est parent de Jules et Luc est parent de Françoise et que Frédéric et Luc sont frère/soeur alors Jules est le cousin de Françoise.

On distingue 2 cas:

1. Le cousin est le fils du frere d'un de ses parents
2. Le cousin est le fils de la soeur d'un de ses parents

**Dans le premier cas, on obtient :**
&forall; X, Y &exist; Z, T (parent(Y, X) &and; frere(Z, Y) &and; fils(T, Z) &RightArrow; frere(X, Y)
**Dans le second cas, on obtient:**
&forall; X, Y &exist; Z, T (parent(Y, X) &and; soeur(Z, Y) &and; fils(T, Z) &RightArrow; frere(X, Y)

On se trouve donc dans le cas 1 `OU` dans le cas 2.
> **Information:** On représente un `ou` dans un code prolog par une nouvelle ligne qui correspond au même prédicat.

**On écrit donc cette phrase, sous forme de code prolog, comme:**
```prolog
cousin(Y1, Y2) :- parent(X2, Y2), frere(X2, X1), fils(Y1, X1).
cousin(Y1, Y2) :- parent(X2, Y2), soeur(X2, X1), fils(Y1, X1).
```

On considère que le prédicat ```cousine(X, Y)``` se lit X est la cousine de Y.


Si Frédéric est parent de Claire et Luc est parent de Françoise et que Frédéric et Luc sont frère/soeur alors Claire est la cousine de Françoise.

On distingue 2 cas:

1. La cousine est la fille du frère d'un de ses parents
2. La cousine est la fille de la soeur d'un de ses parents

**Dans le premier cas, on peut l'écrire sous la forme de la modélisation logique:**
&forall; X, Y, Z, T (parent(Y, X) &and; frere(Z, Y) &and; fille(T, Z) &RightArrow; frere(X, Y)
**Dans le second cas, on obtient:**
&forall; X, Y, Z, T (parent(Y, X) &and; soeur(Z, Y) &and; fille(T, Z) &RightArrow; frere(X, Y)

On se trouve donc dans le cas 1 OU dans le cas 2.

**De plus cette phrase peut s'écrire, sous forme de code prolog, comme:**
```prolog
cousine(Y1, Y2) :- parent(X2, Y2), frere(X2, X1), fille(Y1, X1).
cousine(Y1, Y2) :- parent(X2, Y2), soeur(X2, X1), fille(Y1, X1).
```

_++__Question 6 :__ . Déterminer toutes les relations de parenté et dessiner avec l’application de votre choix (Google
draw par exemple) le(s) arbre(s) généalogique(s) que vous trouvez dans les données.++_

**Nous avons trouvé deux arbres généalogique:**
1. Le premier arbre est le fichier [famille1.pdf](famille1.pdf)
2. Le second arbre est le fichier [famille2.pdf](Famille2.pdf)

---

### 3. _La fin de la solitude_
Dans cette partie nous utiliserons la base de connaissances [solitude.pl](solitude.pl)

Pour que la suite de cette sous partie soit plus facilement compréhensible, nous utiliserons les variables ```I1```, ```N1```, ```T1```, ```C1``` et ```A1``` lorsque
l'on parle de la personne qui est en relation avec la 2eme, qui elle sera representée par les variables ```I2```, ```N2```, ```T2```, ```C2``` et ```A2```.
Nous gardons les notations de l'énoncé (chaque lettre represente la même chose).

_++__Question 1 :__ Donner un ensemble de faits représentant le fichier des candidats.++_

Nous avons créé un base de connaissances contenant 93 personnes.

Pour ce faire, nous avons récupéré l'ensemble des noms des étudiants inscrits au cours d'anglais et étant en Licence d'Informatique en 2023-2024. Nous avons changé les noms de famille.
Nous avons mis l'ensemble de ces noms dans un fichier [google Sheet](https://docs.google.com/spreadsheets/d/16dvMJ5c0fMaGY-aORFeC5Z-8Ruc55MKc5CaVczs5O0E/edit?usp=sharing). Nous avons ensuite concaténer le nom (en minuscule) et le prénom en nom propre pour obtenir par exemple pour BAMBAM SASHA &rightarrow; bambamSasha.

Dans la feuille "choix", nous avons écrit l'ensemble des choix possible pour la taille, l'âge, la couleur de cheveux, les goûts musicaux, literaires et sportifs.

Enfin, nous assignons de manière aléatoire grâce à google app Script, à chaque étudiant, des caractéristiques, des préférences et des goûts.

La dernière étape est de créer les prédicats pour chacune des lignes. (on utilise la fonction concatener). On a plus qu'à copier coller la base de connaissances dans un fichier .pl


_++__Question 2 :__ Écrire les règles définissant ```convient-physiquement(X, Y)``` et ```ont-memes-gouts(X, Y)```.++_

Commencons par le prédicat ```ont-memes-gouts(X, Y)```, qui peut être lu comme X a les mêmes goûts que Y.
Cela signifie que deux personnes ont les mêmes gouts musicaux, literaires et sportifs.
**On peut l'écrire sous forme de modélisation logique:**
&forall; X, Y ((gout(X, M1, L1, S1) &and; gout(Y, M2, L2, S2)) &and; I1&ne;I2 &and; M1=M2 &and; L1=L2 &and; S1=S2) &RightArrow; ont-memes-gouts(X, Y)

**Cela nous permet donc de trouver le code prolog suivant:**
```prolog
ontMemesGouts(I1, I2) :- gout(I1, M1, L1, S1), gout(I2, M2, L2, S2), I1\==I2, M1==M2, L1==L2, S1==S2.
```

Cela nous permet de récupérer les identifiants des personnes, si l'on veut récupérer le noms des personnes il faut rajouter ```personne(I1, N1, _, _, _), personne(I2, N2, _, _, _), ``` au début du prédicat et changer la signature en ```ontMemesGouts(N1, N2)```
**On obtient donc:**
```prolog
ontMemesGouts(N1, N2) :- personne(I1, N1, _, _, _), personne(I2, N2, _, _, _), gout(I1, M1, L1, S1), gout(I2, M2, L2, S2), I1\==I2, M1==M2, L1==L2, S1==S2.
```

On continue par le prédicat convient-physiquement(X, Y), qui peut être lu comme X convient physiquement à Y. Cela signifie que Y recherche une personne de la taille de X, de la couleur de cheveux de X et de l'âge de X.
**On peut l'écrire sous forme de modélisation logique:**
&forall; X, Y ((personne(X, N1, T1, C1, A1) &and; recherche(Y, T2, C2, A2)) &and; T1=T2 &and; C1=C2 &and; A1=A2) &RightArrow; convient-physiquement(X, Y)

**On en conclut donc le code prolog suivant:**
```prolog
convientPhysiquement(I1, I2) :- personne(I1, N1, T1, C1, A1), recherche(I2, T2, C2, A2), I1\==I2, T1==T2, C1==C2, A1==A2.
```
De même que pour ```ontMemesGouts```, on récupère les identifiants des personnes.
**Si on veut récupérer leur nom, on utilisera le code suivant:**
```prolog
convientPhysiquement(N1, N2) :- personne(I1, N1, T1, C1, A1), personne(I2, N2, _, _, _), recherche(I2, T2, C2, A2), I1\==I2, T1==T2, C1==C2, A1==A2.
```

_++__Question 3 :__ En déduire le programme qui détermine les couples assortis.++_

Dans un premier temps, nous allons nous interesser aux personnes qui conviennent aux autres. On dit qu'une personne X convient à une personne Y si X convient Physiquement a Y et si X et Y ont les mêmes goûts.
**On peut écrire cela en logique de predicats comme:**
&forall; X, Y (convientPhysiquement(X, Y) &and; ontMemesGouts(X, Y)) &RightArrow; convient(X, Y)

**Que l'on peut également écrire:**
```prolog
convient(N1, N2) :- convientPhysiquement(N1, N2), ontMemesGouts(N1, N2).
```

On peut maintenant déterminer qu'un couple est assorti si X convient à Y et si Y convient à X.
**Le passage par la modélisation logique donne:**
&forall; X, Y (convient(X, Y) &and; convient(Y, X)) &RightArrow; assortie(X, Y)

**Pour terminer, on peut l'écrire comme le code suivant:**
```prolog
assortie(N1, N2) :- convient(N1, N2), convient(N2, N1).
```

On remarque que très peu de personnes, dans notre base de données,sont assorties (seulement 1 couple).

---

### 4. _Attention à ne pas dépasser !_

Dans cette partie nous travaillerons avec la base de connaissance [solitude.pl](solitude.pl)

_++__Question 1 :__ Écrivez un prédicat ```coloriage(C1, C2, C3, C4)``` qui comportera deux parties. La première partie génère toutes les valeurs possibles de ```C1```, ```C2```, ```C3``` et ```C4```. La seconde vérifie si les colorations obtenues sont conformes à la carte par l’utilisation du prédicat ```X \== Y``` sur les couleurs des
zones contiguës.++_

Dans un premier temps, nous générons les couleurs pour chaque zone, ensuite nous vérifions que les couleurs des zones frontalières soit différentes.
**On peut écrire sous la modélisation logique :**

&forall; C1,C2,C3,C4(couleur(C1) &and; couleur(C2) &and couleur(C3) &and couleur(C4) &and; C1&ne;C2 &and; C1&ne;C3 &and; C1&ne;C4 &and; C3&ne;C2 &and; C3&ne;C4)

**Nous obtenons le code prolog suivant :**

```prolog
coloriage(C1, C2, C3, C4) :- couleur(C1), couleur(C2), couleur(C3), couleur(C4), C1\==C2, C1\==C3, C1\==C4, C3\==C2, C3\==C4.
```

_++__Question 2 :__ Reprenez ce prédicat, et modifiez le programme en déplaçant les tests de différence de couleurs le plus tôt possible dans l’écriture du prédicat, c’est-à-dire en vérifiant les différences de couleurs dès que celles-ci sont instanciées. Quelle en est la conséquence ?++_

Nous générons chaque couleur pour chaque zone et vérifions que les couleurs des zones adjacentes soient différentes avant de définir la couleur d'une nouvelle zone.

**Cela se traduit en logique par :**

&forall; C1,C2,C3,C4(couleur(C1) &and; couleur(C2) &and; C1&ne;C2 &and; couleur(C3) &and; C1&ne;C3 &and; C3&ne;C2 &and; couleur(C4) &and;C1&ne;C4 &and; C3&ne;C4)

**En prolog, on obtient :**

```prolog
coloriage2(C1, C2, C3, C4) :- couleur(C1), couleur(C2), C1\==C2, couleur(C3), C1\==C3, C3\==C2, couleur(C4), C1\==C4, C3\==C4.
```

Grâce à la fonction `trace`, on remarque que l'exécution de notre premier prédicat coloriage écrit une trace de 680 lignes pour une exécution de 0.325 secondes.
Contrairement au second prédicat qui s'exécute en seulement 260 lignes et 0.170 secondes.

Nous vous joignons les deux fichiers `trace` ci-dessus :

1. [trace de coloriage](trace_coloriage.txt)
2. [trace de coloriage2](trace_coloriage2.txt)

## __++2. Graphes et récursivité++__

### 1. _Introduction_

Dans cette partie nous utiliserons la base de connaissances [recursivité.pl](.pl)

_++__Question 1__ :La fonction factorielle. Indice : on peut créer un prédicat ```fact(N, R)``` où la variable ```R``` contiendra le résultat de la fonction, un cas de base est ```fact(0, 1)```.++_

On sait que factorielle 0 équivaut à 1. Si n est un entier strictement positif alors la factorielle de n est égale à n multipliée par la factorielle de n-1.

**Ce qui nous donne en modélisation logique :**

fact(0,1)
(N>0 &and; fact(N-1, R/N)) &RightArrow; fact(N,R))


$$\forall n,fact(n) = \begin{cases} 1  &si~n=0\\ fact(n-1)*n &si~n>0 \end{cases}$$

**Avec prolog, on a alors :**

```prolog
fact(0,1).
fact(N,R) :- N>0, M is N - 1, fact(M,B), R is N*B.
```


_++__Question 2__ :La somme des entiers de 1 à n (en utilisant la récursivité !).++_

La somme d'un nombre seul est lui-même, nous partons de 1. Soit n un entier plus grand que 1, la somme des n premiers entiers équivaut à la somme de n par celle des n-1 premiers entiers.

**On obtient la modélisation logique suivante :**

somme(1,1)
(N>1 &and; somme(N-1, R-N)) &RightArrow; somme(N,R)

$$\begin{aligned}
\forall n, somme(n) = \begin{cases} 1  &si~n=1 \\ somme(n-1)+n &si~n>1 \end{cases}\end{aligned}$$

**Ce qui nous donne :**

```prolog
somme(1,1).
somme(N,R):- N>1, M is N-1, somme(M,B), R is N+B.
```

_++__Question 3__ :La suite de fibonacci F(n) = F(n-1) + F(n-2) avec F(1) = F(2) =1.++_

Soit la suite de Fibonacci définie sur l'ensemble des entiers strictement positifs. Les deux premiers termes de cette suite sont égaux 1. Chaque terme n de la suite de Fibonacci est défini par la somme des deux termes précédents.

**Représenté par la modélisation logique ci-dessous :**

f(1,1).
f(2,1).
(N>2 &and; f(N-1,P1) &and; f(N-2,P2)) &RightArrow; f(N, P1+P2)

$$\forall n, f(n) = \begin{cases} 1  &si~n\in\{1,2\}\\ f(n-1)+f(n-2) &si~n>2 \end{cases}$$


**On obtient le code prolog suivant :**

```prolog
f(1,1).
f(2,1).
f(N,R) :- N>2, M is N-1, X is N-2, f(M,C), f(X,D), R is C+D.
```

_++__Question 4 :__ La fonction d’Ackermann A(m,n), avec m, n entiers positifs++_

Soit la fonction Ackermann définie pour m et n des entiers positifs par :
* n+1 si m=0.
* Le résultat de cette fonction avec les valeurs m-1 et 1 si n=0
* Soit B équivaut à l'appel de Ackermann avec pour paramètre m et n-1. <br>Si m et n sont différents de 0 alors on appelle la fontion avec comme argument m-1 et B.

**On obtient la modélisation logique suivante :**

&forall;M,N,R ((M=0 &and; N&ge;0 &and; R=N+1) &or;
(M>0 &and; N=0 &and; a(M-1,1,R) &or;
&exist;B (M>0 &and; N>0 &and; a(M,N-1,B) &and; a(M-1,B,R)))&RightArrow; a(M,N,R)

$$\forall m,n, a(m,n) = \begin{cases} n+1  &si~m=0\\ a(m-1,1)  &si~m>0~et~n=0\\ a(m-1,a(m,n-1)) &si~m>0~et~n>0 \end{cases}$$

**Cela nous permet donc de trouver le code prolog suivant:**

```prolog
a(0,N,R) :- N>=0, R is N+1.
a(M,0,R) :- M>0, X is M-1, a(X,1,R).
a(M,N,R) :- M>0, N>0, X is M-1, Y is N-1, a(M,Y,B), a(X,B,R).
```

### 2. Graphes dirigés acycliques

_++__Question 1 :__ Écrivez un prédicat ```chemin-oriente(X, Y)``` qui teste s’il existe un chemin orienté de X à Y
dans le graphe. Un chemin orienté est un ensemble de sommets ```U1```, . . . , ```Un``` tels que pour tout
1 &le; i < n, il y a une arête allant de ```Ui``` à ```Ui+1```. Dans notre exemple, il existe un chemin orienté
entre a et d passant par les arêtes (a,b) et (b,d).++_

Il existe un chemin orienté entre X et Y deux sommets si les deux sommets sont les mêmes ou s'il existe une arête entre X et Z et un chemin orienté entre Z et Y.

**On obtient la modélisation logique suivante :**
(sommet(X) &and; sommet(Y) &and; ((X=Y) &or; (arete(X,Z) &and; chemin_oriente(Z,Y)))) &RightArrow; chemin_oriente(X,Y)

**Ce qui donne le code prolog suivant :**

```prolog
chemin_oriente(X,Y) :- sommet(X), sommet(Y), X==Y.
chemin_oriente(X,Y) :- sommet(X), sommet(Y), arete(X,Z), chemin_oriente(Z,Y).
```

_++__Question 2 :__ Modifiez le prédicat ```chemin-oriente``` pour y ajouter un paramètre ```N```. Ainsi, le nouveau prédicat ```chemin-oriente(X, Y, N)``` testera s’il existe un chemin orienté de ```X``` à ```Y``` de taille ```N```. Dans
l’exemple, Le chemin orienté (a,b) et (b,d) est de taille 2.++_

On ajoute une règle à la condition d'arrêt qui vérifie que les deux sommets sont égaux lorques la taille est égale à 0.
Sinon qu'il existe un chemin orienté de taille N-1.


**On obtient la modélisation logique suivante :**

(sommet(X) &and; sommet(Y) &and; ((X=Y &and, N=0) &or; (N>0 &and, arete(X,Z) &and; chemin_oriente(Z,Y,N-1)))) &RightArrow; chemin_oriente(X,Y)

**Ce qui donne le code prolog suivant :**

```
chemin_oriente(X,Y,0) :- sommet(X), sommet(Y), X==Y.
chemin_oriente(X,Y,N) :- taille(N), N>0, sommet(X), sommet(Y), arete(X,Z), M is N-1, chemin_oriente(Z,Y,M).
```


_++__Question 3 :__ Écrivez un prédicat ```chemin(X, Y)``` qui teste s’il existe un ```chemin``` (non-orienté) de ```X``` à ```Y``` dans
le graphe. Un chemin est un ensemble de sommets ```U1```, . . . , ```Un``` tels que pour tout 1 &le; i < n, il
y a une arête allant de ```Ui``` à ```Ui+1``` ou de ```Ui+1``` à ```Ui```.
Dans notre exemple, d, b, c, a est un cheminentre d et a. En déduire un prédicat connecte qui teste si le graphe est connecté. Un grapheest connecté si toutes les paires de sommets sont reliées par un chemin.++_

$$\textcolor{red}{\textbf{Prédicat~chemin}}$$

Il existe un chemin entre X et Y deux sommets si les deux sommets sont les mêmes ou s'il existe un chemin orienté entre X et Y ou Y et X.

**On obtient la modélisation logique suivante :**

(sommet(X) &and; sommet(Y) &and; ((X=Y) &or; (chemin_oriente(X,Y, ) &or; chemin_oriente(Y,X,) ))) &RightArrow; chemin_oriente(X,Y)

**On obtient le code prolog suivant :**

```prolog
chemin(X, Y) :- sommet(X), sommet(Y), X==Y.
chemin(X, Y) :- sommet(X), sommet(Y), cheminoriente(X, Y).
chemin(X, Y) :- sommet(X), sommet(Y), cheminoriente(Y, X).
```

$$\textcolor{red}{\textbf{Prédicat~connecte}}$$

Un graphe est connecté si et seulement si tous ses sommets sont reliés. Autrement dit, il suffit de déterminer s'il existe un chemin entre un sommet et chaque autre sommet du graphe.

**On obtient la modélisation logique suivante :**

(&exist;x,&forall;y,cheminx(x,y))&RightArrow;connecte(x,y)

**Ainsi que le code prolog correspondant :**

```prolog
connecte(_, []).
connecte(X, [Y | Z]) :- sommet(X), sommet(Y), chemin(X, Y), connecte(X, Z).
```

## __++3. Listes et langages++__

### 1. _Introduction_
_++__Question 1 :__ Dans l’interpréteur, tapez la ligne [X | Y] = [a, b, c, d]. Quelle est la réponse ? Que représente X ? Y ?++_

```prolog
?- [a, b, c, d] = [X|Y].
X = a,
Y = [b, c, d].
```

X représente la tête de la liste et Y le corps de liste.

_++__Question 2 :__ . Ensuite, tapez [ X ] = [a, b, c, d]. Quelle est la réponse ? À votre avis, pourquoi ? Indice :
X est une variable, mais la liste contient quatre éléments++_

```prolog
?- [X] = [a, b, c, d].
false.
```

On compare deux listes (une contenant un élément et une contenant quatre éléments). X ne peut pas prendre la valeur de quatre éléments, donc l'interpréteur renvoie ```False```.

### 2. _Opérations sur les listes_

_++__Question 1 :__ Donner le code du prédicat ```head(X, L)``` qui renvoie le premier élément de la liste L.++_

Pour obtenir le premier élément d'une liste, il suffit de renvoyer la tête de celle-ci.

**Le code prolog est le suivant :**

```prolog
head(X,[X | _ ]).
```

_++__Question 2 :__ Coder ```addhead(X, L, L1)```, le prédicat qui ajoute un élément ```X``` au début de la liste L.++_

Ajouter un élément au début d'une liste revient à le mettre en tête de la liste initiale.

**Ce qui nous donne en prolog :**

```prolog
addhead(X,L,[X|L]).
```

_++__Question 3 :__ Coder le prédicat ```last(X, L)```, qui renvoie le dernier élément de la liste L.++_

Le dernier élément d'une liste s'obtient récursivement en renvoyant uniquement le corps de la liste jusqu'à ce qu'il ne reste plus qu'un seul élément.

**Ainsi, nous obtenons en prolog :**

```prolog
last(X,[X]).
last(X,[_| Y]) :- last(X,Y). 
```

_++__Question 4 :__ On aimerait maintenant coder un prédicat addlast(X, L, L1) qui ajoute un élément à la fin de la liste ```L```. Après des jours et des jours de réflexion, on est arrivé au code suivant :++_
```prolog
addlast (X , [] , [ X ]).
addlast (X , L , [ L | X ]).
```
_++Exécutez la ligne suivante : ```addlast(e, [a,b,c,d], Resultat)```. Que se passe-t-il ? Quel est le
problème à votre avis ? Corrigez le prédicat en fonction de vos observations.++_

Voici ce que l'interpréteur renvoie lorsque l'on rentre cette commande :

```prolog
?- addlast(e, [a, b, c, d], L).
L = [[a, b, c, d]|e].
```
Nous crééons une liste de deux éléments dont la tête est une liste et le corps est une variable quelconque.

Pour que ce prédicat soit correct, on ajoute le dernier élément à la fin d'une liste vide, puis les éléments précédents en tête de cette liste.

**La correction de ce prédicat est :**

```prolog
addlast2(X, [], [X]).
addlast2(X, [A|B], [A | Z]) :- addlast2(X, B, Z).
```

_++__Question 5 :__  Enfin, on souhaiterait retourner la liste, par exemple transformer la liste [a, b, c, d] en [d, c, b, a]. Écrire le prédicat ```reverse(L, L1)``` correspondant.++_

Afin d'invervser une liste, il faut ajouter son dernier élément à une liste vide, puis ajouter la tête d'une liste intermédiaire à la fin de la nouvelle liste.
Une liste intermédiaire est une liste obtenue par les appels récursifs de ```reverse.```

**Ce qui nous donne le code prolog suivant :**

```prolog
reverse([], []).
reverse([X|Y], L1) :- reverse(Y, L2), addlast2(X, L2, L1).
```

### 3. _Construction inductive et langages_

Dans cette partie nous utiliserons la base de connaissances [.pl](.pl)

De plus nous utiliserons quelques prédicats supplémentaires afin de rendre nos prédicats de langage plus simples:

```prolog
queLettre(_,[]). 
queLettre(X, L) :- L = [X | S], queLettre(X, S).

count(_, [], 0).
count(X, [X | S], N) :- count(X, S, M), N is M+1.
count(X, [Y | S], N) :- X\==Y, count(X, S, N).
```


_++__Question 1:__++_ $$a^{n}b, n \in \mathbb{N}$$.

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par $$a^{n}b, n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{b\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}~alors~am \in \mathcal{E}$$

**Nous obtenons le code prolog suivant :**

```prolog
langage1([b]).
langage1([a | S]) :- langage1(S).
```

_++__Question 2:__++_ $$ab^{n}, n \in \mathbb{N}$$.

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par $$ab^{n}, n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{a\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}~alors~mb \in \mathcal{E}$$

**Nous obtenons le code prolog suivant :**

```prolog
langage2([a | S]) :- queLettre(b, S). 
```

_++__Question 3:__++_ $$a^{n}b^{m}, n, m \in \mathbb{N}$$.

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par $$a^{n}b^{m}, n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}~alors~am \in \mathcal{E}$$
$$\textcolor{red}{R2 :} si~m \in \mathcal{E}~alors~mb \in \mathcal{E}$$

**Nous obtenons le code prolog suivant :**

```prolog
langage3([]).
langage3([b | S]) :- queLettre(b, S).
langage3([a | S]) :- langage3(S).
```

_++__Question 4:__++_ $$a^{2n}, n \in \mathbb{N}$$.

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par $$a^{2n}, n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}~alors~aam \in \mathcal{E}$$

**Nous obtenons le code prolog suivant :**

```prolog
langage4([]).
langage4([a, a | S]) :- langage4(S).
```

_++__Question 5:__++_ $$a^{n}b^{n}, n \in \mathbb{N}$$.

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par $$a^{n}b^{n}, n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}~alors~amb \in \mathcal{E}$$

**Nous obtenons le code prolog suivant :**

```prolog
langage5(S) :- langage3(S), count(a, S, N1), count(b, S, N1).
```

_++__Question 6:__ L’ensemble des mots palindromes sur {a, b}. Un mot sur cet alphabet est palindrome si on
peut le lire de gauche à droite ET de droite à gauche. Par exemple, abba et bab sont des
palindromes, mais abab et bba n’en sont pas.++_

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par {$$m~\in \mathcal{E}$$ | m est un palindrome}.
$$\textcolor{red}{Base :} \{\epsilon,a,b\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}~alors~ama \in \mathcal{E}$$
$$\textcolor{red}{R2 :} si~m \in \mathcal{E}~alors~bmb \in \mathcal{E}$$

**Nous obtenons le code prolog suivant :**

```prolog
langage6([]).
langage6([a]).
langage6([b]).
langage6([X1|Y1]) :- last(X1, [X1|Y1]), reverse(Y1, [X2| Y2]), langage6(Y2), X1==X2.
```

_++__Question 7:__++_ $$a^{l}b^{m}c^{n}, l, m, n \in \mathbb{N}$$.

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}'$$ l'ensemble des mots défini par $$b^{m}c^{n}, m,n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}'$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}'~alors~bm \in \mathcal{E}'$$
$$\textcolor{red}{R2 :} si~m \in \mathcal{E}'~alors~mc \in \mathcal{E}'$$

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par $$a^{i}b^{m}c^{n}, i,m,n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}'~alors~m \in \mathcal{E}$$
$$\textcolor{red}{R2 :} si~m \in \mathcal{E}~alors~am \in \mathcal{E}$$


**Nous obtenons le code prolog suivant :**

```prolog
langage7bis([]).
langage7bis([c | S]) :- queLettre(c, S).
langage7bis([b | S]) :- langage7bis(S).

langage7(S) :- langage7bis(S).
langage7([a|S]) :- langage7(S). 
```

_++__Question 8:__++_ $$a^{m}b^{n}c^{m}, m, n \in \mathbb{N}$$.

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}'$$ l'ensemble des mots défini par $$b^{m}, m \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}'$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}'~alors~bm \in \mathcal{E}'$$

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par $$a^{m}b^{n}c^{m}, m,n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}'~alors~m \in \mathcal{E}$$
$$\textcolor{red}{R2 :} si~m \in \mathcal{E}~alors~amc \in \mathcal{E}$$

**Nous obtenons le code prolog suivant :**

```prolog
langage8(S) :- langage7(S), count(a, S, N1), count(c, S, N1).
```

_++__Question 9:__ Le langage L qui contient tout les mots sur {a, b} contenant au plus un b. Par exemple
aaabaaaaaa et aa sont dans L mais pas baaaaaaaab.++_

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par {$$m~\in \mathcal{E}$$ | m contient au plus un b}.

$$\textcolor{red}{Base :} \{\epsilon ,b\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}~alors~am \in \mathcal{E}$$
$$\textcolor{red}{R2 :} si~m \in \mathcal{E}~alors~ma \in \mathcal{E}$$

**Nous obtenons le code prolog suivant :**

```prolog
langage9([]).
langage9([b]).
langage9([a|S]) :- langage9(S).
langage9([b|S]) :- queLettre(a, S).
```

_++__Question 10:__ Le langage L qui contient tous les mots ayant le même nombre de a et de b. Par exemple,
aaababbb et abba sont dans L mais pas aabbb.++_

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par {$$m~\in \mathcal{E}$$ | m contient autant de a que de b}.

$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}~alors~abm \in \mathcal{E}$$
$$\textcolor{red}{R2 :} si~m \in \mathcal{E}~alors~bam \in \mathcal{E}$$
$$\textcolor{red}{R3 :} si~m \in \mathcal{E}~alors~amb \in \mathcal{E}$$
$$\textcolor{red}{R4 :} si~m \in \mathcal{E}~alors~bma \in \mathcal{E}$$

**Nous obtenons le code prolog suivant :**

```prolog
langage10bis([]).
langage10bis([a|S]) :- langage10bis(S).
langage10bis([b|S]) :- langage10bis(S).
langage10bis([b|S]) :- queLettre(a, S).
langage10bis([a|S]) :- queLettre(b, S).
langage10bis([b|S]) :- queLettre(b, S).
langage10bis([a|S]) :- queLettre(a, S).

langage10(S) :- langage10bis(S), count(a, S, N), count(b, S, N).
```

_++__Question 11:__++_ $$a^{n}b^{n}c^{n}, n \in \mathbb{N}$$.  **Indice**: l(S) :- l_count(S, N, N, N).

**La construction inductive de ce langage est :**

On appelle $$\mathcal{E}'$$ l'ensemble des mots défini par $$a^{n}, n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}'$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}'~alors~am \in \mathcal{E}'$$

On appelle $$\mathcal{E}''$$ l'ensemble des mots défini par $$b^{n}, n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}''$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}''~alors~bm \in \mathcal{E}''$$

On appelle $$\mathcal{E}'''$$ l'ensemble des mots défini par $$c^{n}, n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}'''$$
$$\textcolor{red}{R1 :} si~m \in \mathcal{E}'''~alors~cm \in \mathcal{E}'''$$

On appelle $$\mathcal{E}$$ l'ensemble des mots défini par $$a^{n}b^{n}c^{n}, n \in \mathbb{N}$$.
$$\textcolor{red}{Base :} \{\epsilon\} \in \mathcal{E}$$
$$\textcolor{red}{R1 :} si~m_{1} \in \mathcal{E}',~m_{2} \in \mathcal{E}'',~m_{3} \in \mathcal{E}''',|m_{1}|=|m_{2}|=|m_{3}|~alors~m_{1}~m_{2}~m_{3} \in \mathcal{E}$$


**Nous obtenons le code prolog suivant :**

```prolog
langage11(S) :- langage7(S), count(a, S, N), count(b, S, N), count(c, S, N).
```
