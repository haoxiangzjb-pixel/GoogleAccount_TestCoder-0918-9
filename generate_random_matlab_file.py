import random
import string

def generate_random_matlab_mean_function():
    # Generate a random filename with .m extension
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    random_filename = f"mean_func_{random_string}.m"
    
    # Content of the MATLAB mean calculation function
    matlab_function = """function mean_val = calculate_mean(data)
% CALCULATE_MEAN computes the mean value of the input data
% Input: data - a vector or matrix of numeric values
% Output: mean_val - the mean value of the input data

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    mean_val = sum(data(:)) / numel(data);
end
"""
    
    # Write the function content to the file with random name
    with open(random_filename, 'w') as file:
        file.write(matlab_function)
    
    print(f"MATLAB function saved to file: {random_filename}")
    return random_filename

# Generate the random MATLAB function file
random_file = generate_random_matlab_mean_function()