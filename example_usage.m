% 示例：使用 solve_linear_system 函数求解线性方程组
% 方程组示例：
% 2x + 3y + z = 1
% x - y + 2z = 4
% 3x + y - z = 2

% 定义系数矩阵 A
A = [2, 3, 1;
     1, -1, 2;
     3, 1, -1];

% 定义常数向量 b
b = [1; 4; 2];

% 调用函数求解
x = solve_linear_system(A, b);

% 显示结果
fprintf('方程组的解为:\n');
fprintf('x = %.4f\n', x(1));
fprintf('y = %.4f\n', x(2));
fprintf('z = %.4f\n', x(3));

% 验证解
fprintf('\n验证解的正确性:\n');
result = A * x;
fprintf('Ax = \n');
disp(result);
fprintf('b = \n');
disp(b);