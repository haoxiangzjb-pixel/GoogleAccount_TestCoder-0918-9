% База фактов о семье (Family facts in Prolog)

% Мужчины
male(иван).
male(петр).
male(сергей).
male(андрей).
male(михаил).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(татьяна).

% Родители (parent, child)
parent(иван, андрей).
parent(иван, ольга).
parent(мария, андрей).
parent(мария, ольга).
parent(петр, екатерина).
parent(петр, татьяна).
parent(анна, екатерина).
parent(анна, татьяна).
parent(сергей, миша).
parent(ольга, миша).

% Браки (spouse1, spouse2)
spouse(иван, мария).
spouse(петр, анна).
spouse(сергей, ольга).

% Правила (родственные связи)
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, Parent), parent(Parent, Grandchild).
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, Parent), parent(Parent, Grandchild).
sibling(X, Y) :- parent(Parent, X), parent(Parent, Y), X \= Y.
brother(Person, Sibling) :- male(Person), sibling(Person, Sibling).
sister(Person, Sibling) :- female(Person), sibling(Person, Sibling).