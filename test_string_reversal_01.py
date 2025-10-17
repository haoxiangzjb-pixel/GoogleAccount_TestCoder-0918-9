def reverse_string(s):
    """Function to reverse a string."""
    return s[::-1]

def test_reverse_string():
    """Pytest function to test string reversal."""
    # Test cases for string reversal
    assert reverse_string("hello") == "olleh"
    assert reverse_string("") == ""
    assert reverse_string("a") == "a"
    assert reverse_string("ab") == "ba"
    assert reverse_string("12345") == "54321"
    assert reverse_string("Hello World!") == "!dlroW olleH"
    assert reverse_string("racecar") == "racecar"  # palindrome test
    
    print("All tests passed!")