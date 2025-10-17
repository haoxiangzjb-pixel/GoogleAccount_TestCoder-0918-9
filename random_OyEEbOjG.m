function result = mean_function(arr)
    % Вычисляет среднее значение массива
    result = sum(arr(:)) / numel(arr);
end