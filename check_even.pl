% Prolog predicate to check if a number is even
% Usage: is_even(Number).
% This will succeed if the number is even, and fail otherwise.

is_even(Number) :-
    % Check if the number is an integer
    integer(Number),
    % Check if the number is divisible by 2
    0 is Number mod 2.

% Example queries:
% is_even(4).  % This will succeed (true).
% is_even(5).  % This will fail (false).
% is_even(0).  % This will succeed (true).
% is_even(-2). % This will succeed (true).
% is_even(3.5).% This will fail (false) because 3.5 is not an integer.
