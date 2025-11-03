! Fortran function to calculate the square root of a number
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
    real :: guess, new_guess, tolerance
    integer :: iterations
    
    tolerance = 1.0e-7
    guess = x / 2.0  ! Initial guess
    
    ! Newton's method iteration
    do iterations = 1, 100
        new_guess = 0.5 * (guess + x / guess)
        if (abs(new_guess - guess) < tolerance) then
            exit
        end if
        guess = new_guess
    end do
    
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