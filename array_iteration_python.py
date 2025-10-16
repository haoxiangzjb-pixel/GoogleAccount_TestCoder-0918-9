#!/usr/bin/env python3

# Define a list of elements (equivalent to Ruby array)
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

print("Using for loop to iterate through the list:")
for element in elements:
    print(element)

print("\nUsing enumerate to iterate with index:")
for index, element in enumerate(elements):
    print(f"{index}: {element}")

print("\nUsing map function with lambda to transform elements:")
capitalized = list(map(lambda x: x.capitalize(), elements))
print(', '.join(capitalized))

print("\nUsing filter function with lambda to filter elements:")
long_names = list(filter(lambda x: len(x) > 5, elements))
print(f"Elements with more than 5 characters: {', '.join(long_names)}")

print("\nUsing list comprehension (Pythonic way):")
squared_lengths = [len(item) for item in elements]
print(f"Lengths of each element: {squared_lengths}")