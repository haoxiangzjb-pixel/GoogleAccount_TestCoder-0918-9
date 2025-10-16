function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量

% 检查输入参数
if nargin ~= 2
    error('需要两个输入参数: A 和 b');
end

% 检查矩阵维度是否匹配
[rows_A, cols_A] = size(A);
if rows_A ~= length(b)
    error('矩阵A的行数必须与向量b的长度相同');
end

% 检查矩阵是否为方阵（对于唯一解）
if cols_A ~= rows_A
    warning('系数矩阵不是方阵，可能没有唯一解');
end

% 检查矩阵的秩以确定解的存在性和唯一性
rank_A = rank(A);
rank_Ab = rank([A, b]);

if rank_A ~= rank_Ab
    error('方程组无解');
elseif rank_A < cols_A
    warning('方程组有无穷多解，返回一个特解');
    x = A \ b;  % 使用MATLAB的反斜杠运算符求解
else
    % 唯一解的情况
    x = A \ b;
end

% 验证解的正确性（可选）
residual = A * x - b;
if norm(residual) > 1e-10
    warning('解的精度可能较低，残差范数为: %f', norm(residual));
end

end