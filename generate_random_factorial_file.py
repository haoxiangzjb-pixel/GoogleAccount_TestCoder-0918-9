import random
import string
import os


def generate_random_filename(extension=".py", length=10):
    """
    Generate a random filename with the specified extension.
    
    Args:
        extension (str): File extension (default: ".py")
        length (int): Length of the random part of the filename (default: 10)
    
    Returns:
        str: Random filename with the specified extension
    """
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))
    return f"{random_part}{extension}"


def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result


def save_factorial_function_to_random_file():
    """
    Save the factorial function to a randomly named Python file.
    
    Returns:
        str: The name of the file where the function was saved
    """
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the file
    content = '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result


# Example usage
if __name__ == "__main__":
    print(f"Factorial of 5 is: {factorial(5)}")
    print(f"Factorial of 0 is: {factorial(0)}")
    print(f"Factorial of 1 is: {factorial(1)}")
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Factorial function saved to: {random_filename}")
    return random_filename


# Run the function to create a random file with the factorial function
if __name__ == "__main__":
    save_factorial_function_to_random_file()