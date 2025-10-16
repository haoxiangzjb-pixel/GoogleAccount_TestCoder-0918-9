% 示例：使用 solve_linear_system 函数求解线性方程组

% 示例 1: 2x2 系统
fprintf('示例 1: 求解 2x2 线性方程组\n');
A1 = [2 1; 1 -3];
b1 = [5; 7];
x1 = solve_linear_system(A1, b1);
fprintf('A = \n');
disp(A1);
fprintf('b = \n');
disp(b1);
fprintf('解 x = \n');
disp(x1);

% 验证解
fprintf('验证: A*x 应该等于 b\n');
fprintf('A*x = \n');
disp(A1*x1);
fprintf('b = \n');
disp(b1);
fprintf('\n');

% 示例 2: 3x3 系统
fprintf('示例 2: 求解 3x3 线性方程组\n');
A2 = [3 2 -1; 2 -2 4; -1 0.5 -1];
b2 = [1; -2; 0];
x2 = solve_linear_system(A2, b2);
fprintf('A = \n');
disp(A2);
fprintf('b = \n');
disp(b2);
fprintf('解 x = \n');
disp(x2);

% 验证解
fprintf('验证: A*x 应该等于 b\n');
fprintf('A*x = \n');
disp(A2*x2);
fprintf('b = \n');
disp(b2);
fprintf('\n');

% 示例 3: 奇异矩阵（接近奇异的情况）
fprintf('示例 3: 接近奇异的矩阵\n');
A3 = [1 2; 2 4.0001];  % 接近奇异
b3 = [3; 6];
x3 = solve_linear_system(A3, b3);
fprintf('A = \n');
disp(A3);
fprintf('b = \n');
disp(b3);
fprintf('解 x = \n');
disp(x3);
fprintf('注意：由于矩阵接近奇异，可能会有警告信息\n');