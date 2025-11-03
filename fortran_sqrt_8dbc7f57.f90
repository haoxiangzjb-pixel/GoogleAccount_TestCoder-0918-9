! Fortran function to calculate the square root
real function calculate_sqrt(x)
    implicit none
    real, intent(in) :: x
    
    ! Check if input is negative
    if (x < 0.0) then
        print *, 'Error: Cannot calculate square root of negative number'
        calculate_sqrt = -1.0  ! Return error value
        return
    end if
    
    ! Calculate square root using Newton's method
    real :: guess, new_guess
    integer :: i
    
    if (x == 0.0) then
        calculate_sqrt = 0.0
        return
    end if
    
    ! Initial guess
    guess = x / 2.0
    
    ! Newton's method iteration
    do i = 1, 20  ! Maximum 20 iterations
        new_guess = (guess + x / guess) / 2.0
        if (abs(new_guess - guess) < 1.0e-7) then
            calculate_sqrt = new_guess
            return
        end if
        guess = new_guess
    end do
    
    ! If it doesn't converge, return the best guess
    calculate_sqrt = new_guess
end function calculate_sqrt

! Example program to test the function
program test_sqrt
    implicit none
    real :: calculate_sqrt
    real :: test_value
    
    test_value = 25.0
    print *, 'Square root of ', test_value, ' is ', calculate_sqrt(test_value)
    
    test_value = 2.0
    print *, 'Square root of ', test_value, ' is ', calculate_sqrt(test_value)
    
    test_value = 0.0
    print *, 'Square root of ', test_value, ' is ', calculate_sqrt(test_value)
end program test_sqrt