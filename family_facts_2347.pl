% База фактов Prolog о семье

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

% Правила для определения братьев и сестёр
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Правило для определения дедушек и бабушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Правило для определения детей
child(X, Y) :- parent(Y, X).

% Правило для определения бабушек (женщины, которые являются родителями родителей)
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Правило для определения дедушек (мужчины, которые являются родителями родителей)
grandfather(X, Z) :- grandparent(X, Z), male(X).

% Правило для определения потомков
descendant(X, Y) :- parent(Y, X).
descendant(X, Y) :- parent(Y, Z), descendant(X, Z).