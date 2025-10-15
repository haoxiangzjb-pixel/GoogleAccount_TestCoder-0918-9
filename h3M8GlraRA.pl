% 定义基本的家庭关系事实
parent(tom, bob).
parent(tom, liz).
parent(bob, pat).
parent(bob, ann).
parent(pat, jim).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 为了完整性，也可以定义反向关系
grandchild(Z, X) :- grandparent(X, Z).