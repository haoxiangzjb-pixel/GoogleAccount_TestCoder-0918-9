# Template for generating repetitive code in Nim
# This template demonstrates how to create generic functions that can be reused

import std/random

# Generic template for creating repetitive functions
template createRepetitiveFunction(name: untyped, count: int, body: untyped) =
  ## Creates a function that repeats an action 'count' times
  proc name() =
    for i in 0..<count:
      body

# Example usage of the template
createRepetitiveFunction(printHello, 5) do:
  echo "Hello, World! ", i+1

# Template for creating multiple similar procedures
template createMultipleProcs(names: varargs[untyped], body: untyped) =
  ## Creates multiple procedures with the same body
  for name in names:
    proc name() = 
      body

# Example of creating multiple similar procedures
proc actionA() = echo "Action A executed"
proc actionB() = echo "Action B executed" 
proc actionC() = echo "Action C executed"

# Template for creating repetitive data structures
template createMultipleVars(prefix: string, count: int, typ: typedesc) =
  ## Creates multiple variables with a prefix and sequential numbering
  var
    when count > 0: `prefix & "0"`*: typ
    when count > 1: `prefix & "1"`*: typ
    when count > 2: `prefix & "2"`*: typ
    when count > 3: `prefix & "3"`*: typ
    when count > 4: `prefix & "4"`*: typ
    # Can extend this pattern as needed

# More flexible template for generating repetitive code
template loopGenerate(count: int, body: untyped) =
  ## Generates code that repeats 'count' times
  for tempIndex in 0..<count:
    block:
      body

# Example usage
when isMainModule:
  printHello()
  
  # Using loopGenerate template
  echo "\nUsing loopGenerate template:"
  loopGenerate(3) do:
    echo "Generated iteration: ", tempIndex + 1