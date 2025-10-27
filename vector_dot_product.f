C     Fortran subprogram to calculate vector dot product
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
C
C     Calculate the dot product of two vectors A and B
C
C     Parameters:
C     N      - Size of the vectors
C     A      - First vector
C     B      - Second vector
C     RESULT - Result of the dot product
C
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
C     Initialize result to zero
      RESULT = 0.0
      
C     Calculate dot product
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      ENDDO
      
      RETURN
      END