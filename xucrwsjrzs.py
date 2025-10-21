import random

# Define an array of elements
my_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Define a function that acts like a Ruby block
def print_element(element):
    print(element)

# Iterate through the array and apply the 'block' function to each element
for element in my_array:
    print_element(element)

print('\nUsing a lambda function (similar to Ruby blocks):')
# Using a lambda function which is similar to Ruby blocks
for element in my_array:
    (lambda x: print(x))(element)

