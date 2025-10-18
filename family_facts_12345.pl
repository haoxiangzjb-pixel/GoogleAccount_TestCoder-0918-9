% Family facts database in Prolog
% Gender facts
male(john).
male(mike).
male(david).
male(peter).
female(mary).
female(lisa).
female(susan).
female(emma).

% Parent-child relationships
parent(john, mike).
parent(john, lisa).
parent(mary, mike).
parent(mary, lisa).
parent(david, peter).
parent(david, emma).
parent(susan, peter).
parent(susan, emma).
parent(mike, david).
parent(mike, susan).

% Derived relationships
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandparent(Grandparent, Grandchild) :- parent(Grandparent, X), parent(X, Grandchild).
grandfather(Grandfather, Grandchild) :- grandparent(Grandfather, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- grandparent(Grandmother, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Person, Sibling) :- sibling(Person, Sibling), male(Person).
sister(Person, Sibling) :- sibling(Person, Sibling), female(Person).