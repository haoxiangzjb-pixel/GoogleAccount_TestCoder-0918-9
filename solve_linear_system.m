function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的行列式（对于方阵）
    if m == n
        detA = det(A);
        if abs(detA) < 1e-10
            warning('矩阵接近奇异，解可能不稳定');
        end
    end
    
    % 求解线性方程组
    % 使用左除运算符，MATLAB会自动选择最合适的算法
    x = A \ b;
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-10
        warning(['解的残差较大: ', num2str(residual)]);
    end
    
    fprintf('线性方程组求解完成\n');
    fprintf('解向量 x = \n');
    disp(x);
    fprintf('残差 ||Ax - b|| = %e\n', residual);
end