% База фактов о семье (Family facts database in Prolog)

% Предикаты для родителей
parent(alex, bob).
parent(alex, carol).
parent(betty, bob).
parent(betty, carol).
parent(david, eve).
parent(david, frank).
parent(anna, eve).
parent(anna, frank).
parent(bob, grace).
parent(bob, heidi).
parent(carol, iris).
parent(carol, jack).
parent(frank, kyle).
parent(eve, kyle).

% Предикаты для мужчин
male(alex).
male(bob).
male(david).
male(frank).
male(kyle).

% Предикаты для женщин
female(betty).
female(carol).
female(anna).
female(eve).
female(iris).
female(grace).
female(heidi).
female(jack).

% Предикаты для брака
married(alex, betty).
married(david, anna).
married(bob, lisa).
married(eve, george).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).