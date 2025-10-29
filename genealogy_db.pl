% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(михаил).
male(алексей).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).

% Родители (parent, child)
parent(иван, пётр).
parent(иван, екатерина).
parent(мария, пётр).
parent(мария, екатерина).
parent(пётр, алексей).
parent(пётр, татьяна).
parent(анна, алексей).
parent(анна, татьяна).
parent(андрей, миша).
parent(ольга, миша).

% Предикаты для определения отца и матери
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Предикат для братьев и сестёр
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Предикат для братьев
brother(Brother, Person) :- male(Brother), sibling(Brother, Person).

% Предикат для сестёр
sister(Sister, Person) :- female(Sister), sibling(Sister, Person).

% Предикат для дедушек
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, Parent), parent(Parent, Grandchild).

% Предикат для бабушек
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, Parent), parent(Parent, Grandchild).