import numpy as np

def main():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("Matrix Multiplication using NumPy")
    print("=" * 35)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A (2x3):")
    print(matrix_a)
    print("\nMatrix B (3x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of A × B (2x2):")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: A is {matrix_a.shape}, B is {matrix_b.shape}, Result is {result.shape}")
    
    # Additional example with random matrices
    print("\n" + "=" * 35)
    print("Random 3x3 Matrix Multiplication Example:")
    
    rand_matrix1 = np.random.randint(1, 10, size=(3, 3))
    rand_matrix2 = np.random.randint(1, 10, size=(3, 3))
    
    print("Random Matrix 1:")
    print(rand_matrix1)
    print("\nRandom Matrix 2:")
    print(rand_matrix2)
    
    rand_result = np.dot(rand_matrix1, rand_matrix2)
    print("\nResult of Random Matrix Multiplication:")
    print(rand_result)

if __name__ == "__main__":
    main()