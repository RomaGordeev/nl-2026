% Факты: отношение parent(Родитель, Ребёнок).
parent(anna, boris).
parent(anna, vera).
parent(boris, gleb).
parent(vera, dasha).

% Правило: X является предком Y.
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

sibling(X, Y) :- parent(P, X), parent(P, Y), dif(X, Y).
