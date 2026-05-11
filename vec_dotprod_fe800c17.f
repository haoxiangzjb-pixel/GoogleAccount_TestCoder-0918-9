      SUBROUTINE DOTPRODUCT_VEC(A, B, N, RESULT)
C
C     计算两个向量的点积
C     参数:
C       A      - 输入向量A (实数数组)
C       B      - 输入向量B (实数数组)
C       N      - 向量长度 (整数)
C       RESULT - 输出结果 (实数)
C
      IMPLICIT NONE
      INTEGER N, I
      REAL A(N), B(N), RESULT
      
      RESULT = 0.0
      DO 10 I = 1, N
         RESULT = RESULT + A(I) * B(I)
   10 CONTINUE
      
      RETURN
      END
