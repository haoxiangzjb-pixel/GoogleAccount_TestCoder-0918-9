% База фактов Prolog о семье

% Мужчины
male(иван).
male(павел).
male(сергей).
male(андрей).
male(михаил).
male(дмитрий).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).
female(юлия).

% Родители (родитель, ребенок)
parent(иван, сергей).
parent(иван, анна).
parent(мария, сергей).
parent(мария, анна).
parent(павел, михаил).
parent(павел, юлия).
parent(ольга, михаил).
parent(ольга, юлия).
parent(сергей, дмитрий).
parent(екатерина, дмитрий).
parent(андрей, татьяна).

% Браки (муж, жена)
married(иван, мария).
married(павел, ольга).
married(сергей, екатерина).
married(андрей, татьяна).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
grandfather(Grandfather, Grandchild) :- parent(Grandfather, Parent), parent(Parent, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- parent(Grandmother, Parent), parent(Parent, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Brother, Sibling) :- male(Brother), sibling(Brother, Sibling).
sister(Sister, Sibling) :- female(Sister), sibling(Sister, Sibling).