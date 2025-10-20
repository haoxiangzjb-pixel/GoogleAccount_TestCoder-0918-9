% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).

% 定义祖父关系：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲
grandfather(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z), 
    male(X).

% 定义祖母关系：X是Z的祖母，如果X是Y的母亲，且Y是Z的父亲或母亲
grandmother(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z), 
    female(X).

% 定义祖孙关系：X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 定义性别（用于区分祖父和祖母）
male(tom).
male(bob).
male(jim).
female(liz).
female(pat).
female(ann).

% 递归定义祖先关系：X是Z的祖先，如果X是Y的直接父母
% 或者X是Y的祖先，且Y是Z的直接父母
ancestor(X, Z) :- 
    parent(X, Z).

ancestor(X, Z) :- 
    parent(X, Y), 
    ancestor(Y, Z).