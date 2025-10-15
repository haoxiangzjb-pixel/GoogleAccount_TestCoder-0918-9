% База фактов о семье (Family facts database)

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(виталий).
male(александр).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(татьяна).
female(дарья).

% Родители (parent/2: parent(родитель, ребёнок))
parent(иван, сергей).
parent(иван, ольга).
parent(мария, сергей).
parent(мария, ольга).
parent(пётр, анна).
parent(пётр, александр).
parent(анна, дарья).
parent(андрей, дарья).
parent(екатерина, татьяна).
parent(виталий, татьяна).

% Браки (married/2)
married(иван, мария).
married(пётр, анна).
married(андрей, екатерина).

% Правила (Rules)
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).