function result = calculate_mean(input_array)
    % This function calculates the mean value of an input array
    % Input: input_array - numeric array of values
    % Output: result - mean value of the input array
    
    if isempty(input_array)
        result = NaN; % Return NaN for empty arrays
    else
        result = sum(input_array) / length(input_array);
    end
end