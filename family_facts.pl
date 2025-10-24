% База фактов Prolog о семье
% Родители
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, elena).
parent(maria, dmitriy).
parent(ivan, svetlana).
parent(ivan, alexei).
parent(elena, oleg).
parent(dmitriy, natalia).
parent(svetlana, tatyana).
parent(alexei, viktor).

% Муж/жена
spouse(anna, petr).
spouse(petr, anna).
spouse(maria, sergey).
spouse(sergey, maria).
spouse(ivan, olga).
spouse(olga, ivan).
spouse(elena, andrey).
spouse(andrey, elena).

% Мужчины
male(petr).
male(ivan).
male(dmitriy).
male(alexei).
male(oleg).
male(viktor).
male(sergey).
male(andrey).

% Женщины
female(anna).
female(maria).
female(elena).
female(svetlana).
female(natalia).
female(tatyana).
female(olga).

% Возраст
age(anna, 70).
age(petr, 72).
age(maria, 45).
age(ivan, 42).
age(sergey, 47).
age(elena, 20).
age(dmitriy, 18).
age(svetlana, 16).
age(alexei, 14).
age(olga, 40).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).