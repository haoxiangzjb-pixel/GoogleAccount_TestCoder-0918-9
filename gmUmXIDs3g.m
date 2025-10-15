function result = mean_function(arr)
    % Вычисляет среднее значение элементов массива
    result = sum(arr(:)) / numel(arr);
end