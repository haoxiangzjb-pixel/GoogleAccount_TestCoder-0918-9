! Fortran subprogram to calculate the dot product of two vectors
subroutine dot_product_vec(a, b, n, result)
    implicit none
    
    ! Input parameters
    integer, intent(in) :: n                    ! Size of vectors
    real, intent(in) :: a(n), b(n)             ! Input vectors
    real, intent(out) :: result                ! Result of dot product
    
    ! Local variables
    integer :: i
    real :: sum
    
    ! Calculate dot product
    sum = 0.0
    do i = 1, n
        sum = sum + a(i) * b(i)
    end do
    
    result = sum
end subroutine dot_product_vec

! Example program to demonstrate the subroutine
program test_dot_product
    implicit none
    
    integer, parameter :: n = 3
    real :: vector_a(n) = [1.0, 2.0, 3.0]
    real :: vector_b(n) = [4.0, 5.0, 6.0]
    real :: result
    
    call dot_product_vec(vector_a, vector_b, n, result)
    
    print *, 'Vector A: ', vector_a
    print *, 'Vector B: ', vector_b
    print *, 'Dot product: ', result
    
end program test_dot_product