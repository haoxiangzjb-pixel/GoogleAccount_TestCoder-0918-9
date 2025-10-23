% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, alice).
parent(mary, bob).
parent(tom, lisa).
parent(tom, mike).
parent(alice, sarah).
parent(bob, dave).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母（统称祖父母）关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系规则
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义性别基本事实
male(john).
male(tom).
male(bob).
male(mike).
male(dave).

female(mary).
female(alice).
female(lisa).
female(sarah).