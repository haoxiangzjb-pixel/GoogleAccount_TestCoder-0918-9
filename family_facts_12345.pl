% База фактов о семье (Family facts database in Prolog)

% Предикаты для родительских отношений
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Предикаты для пола
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% Правила для определения потомков
child(X, Y) :- parent(Y, X).

% Правило для определения бабушек/дедушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Правило для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Правило для определения дядей/тетей
aunt_or_uncle(X, Y) :- parent(Z, Y), sibling(Z, X).

% Правило для определения братьев
brother(X, Y) :- sibling(X, Y), male(X).

% Правило для определения сестер
sister(X, Y) :- sibling(X, Y), female(X).