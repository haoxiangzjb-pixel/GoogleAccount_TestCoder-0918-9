      SUBROUTINE DOTPRODUCT_VEC(A, B, N, RESULT)
C     计算两个向量的点积
C     输入:
C       A - 第一个向量 (实数数组)
C       B - 第二个向量 (实数数组)
C       N - 向量长度 (整数)
C     输出:
C       RESULT - 点积结果 (实数)

      IMPLICIT NONE
      INTEGER N, I
      REAL A(N), B(N), RESULT

      RESULT = 0.0
      DO 10 I = 1, N
         RESULT = RESULT + A(I) * B(I)
   10 CONTINUE

      RETURN
      END
