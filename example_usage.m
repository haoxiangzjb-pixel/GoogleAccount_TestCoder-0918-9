% 示例：使用 solve_linear_system 函数求解线性方程组

% 定义线性方程组 Ax = b
% 例如，求解以下方程组：
% 2x + 3y = 7
% 4x - y = 1

A = [2, 3; 4, -1];  % 系数矩阵
b = [7; 1];         % 常数向量

% 调用函数求解
x = solve_linear_system(A, b);

% 显示结果
fprintf('解为:\n');
fprintf('x = %.4f\n', x(1));
fprintf('y = %.4f\n', x(2));

% 验证解
verification = A * x;
fprintf('\n验证 A*x = \n');
disp(verification);
fprintf('原始 b 向量 = \n');
disp(b);

% 测试其他情况
fprintf('\n\n测试其他情况：\n');
% 测试唯一解的情况
fprintf('1. 唯一解情况：\n');
A1 = [3, 2, -1; 2, -2, 4; -1, 0.5, -1];
b1 = [1; -2; 0];
x1 = solve_linear_system(A1, b1);
fprintf('解: ');
disp(x1);

% 测试无解的情况
fprintf('\n2. 无解情况测试：\n');
A2 = [1, 2; 2, 4];  % 第二行是第一行的倍数
b2 = [3; 5];        % 但结果不是对应倍数，所以无解
try
    x2 = solve_linear_system(A2, b2);
    fprintf('解: ');
    disp(x2);
catch ME
    fprintf('捕获错误: %s\n', ME.message);
end