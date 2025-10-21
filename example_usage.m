% 示例：使用solve_linear_system函数求解线性方程组
%
% 求解以下线性方程组：
% 2x + y = 3
% x - y = 0

% 定义系数矩阵A和常数向量b
A = [2, 1; 1, -1];
b = [3; 0];

% 调用函数求解
x = solve_linear_system(A, b);

% 显示结果
fprintf('方程组的解为:\n');
fprintf('x = %.2f\n', x(1));
fprintf('y = %.2f\n', x(2));

% 验证解的正确性
result = A * x;
fprintf('\n验证 A*x = b:\n');
fprintf('计算结果: [%.2f, %.2f]^T\n', result(1), result(2));
fprintf('实际b值:  [%.2f, %.2f]^T\n', b(1), b(2));

% 示例2：求解三元线性方程组
% 3x + 2y - z = 1
% 2x - 2y + 4z = -2
% -x + 0.5y - z = 0

fprintf('\n\n示例2：三元线性方程组\n');
A2 = [3, 2, -1; 2, -2, 4; -1, 0.5, -1];
b2 = [1; -2; 0];

x2 = solve_linear_system(A2, b2);

fprintf('方程组的解为:\n');
fprintf('x = %.2f\n', x2(1));
fprintf('y = %.2f\n', x2(2));
fprintf('z = %.2f\n', x2(3));

% 验证解的正确性
result2 = A2 * x2;
fprintf('\n验证 A2*x2 = b2:\n');
for i = 1:length(b2)
    fprintf('方程%d: 计算结果=%.2f, 实际值=%.2f\n', i, result2(i), b2(i));
end