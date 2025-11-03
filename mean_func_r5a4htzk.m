function mean_val = calculate_mean(data)
% CALCULATE_MEAN computes the mean value of the input data
% Input: data - a vector or matrix of numeric values
% Output: mean_val - the mean value of the input data

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    mean_val = sum(data(:)) / numel(data);
end
