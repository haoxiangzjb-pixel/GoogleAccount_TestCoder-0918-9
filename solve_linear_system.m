function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2 1; 1 -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);

    % 检查矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if size(A, 1) ~= size(A, 2)
        error('矩阵A必须是方阵');
    end
    
    % 检查矩阵是否奇异
    detA = det(A);
    if abs(detA) < eps
        warning('矩阵接近奇异，可能无唯一解');
        % 尝试使用伪逆求解
        x = pinv(A) * b;
    else
        % 使用左除运算符求解（MATLAB推荐方法）
        x = A \ b;
    end
    
    % 验证解的正确性
    residual = A * x - b;
    if norm(residual) > 1e-10
        warning('解的精度可能不高，残差为: %e', norm(residual));
    end
end