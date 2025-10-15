% Prolog predicate to check if a number is even
% Usage: is_even(Number) succeeds if Number is even, fails otherwise

is_even(Number) :-
    Number mod 2 =:= 0.

% Alternative implementation that handles negative numbers the same way
is_even_alt(Number) :-
    abs(Number) mod 2 =:= 0.

% Example usage:
% ?- is_even(4).
% true.
%
% ?- is_even(5).
% false.