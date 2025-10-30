-- Create a table with methods and metatable
local myTable = {}

-- Define methods for the table
function myTable:new(value)
    local obj = {
        value = value or 0
    }
    setmetatable(obj, self)
    self.__index = self
    return obj
end

function myTable:getValue()
    return self.value
end

function myTable:setValue(newValue)
    self.value = newValue
end

function myTable:increment()
    self.value = self.value + 1
end

function myTable:__tostring()
    return "MyTable Object with value: " .. tostring(self.value)
end

function myTable:__add(other)
    local result = myTable:new()
    result.value = self.value + other.value
    return result
end

-- Create an instance
local obj1 = myTable:new(10)
local obj2 = myTable:new(5)

print(obj1) -- Uses __tostring method
print(obj2)

obj1:increment()
print("After incrementing obj1: " .. obj1:getValue())

local obj3 = obj1 + obj2  -- Uses __add method
print("Sum of obj1 and obj2: " .. obj3:getValue())

-- Return the table so it can be used as a module
return myTable