-- Lua table with methods and metatable
local Person = {}
Person.__index = Person

-- Constructor method
function Person:new(name, age)
    local obj = {
        name = name or "Unknown",
        age = age or 0
    }
    setmetatable(obj, Person)
    return obj
end

-- Method to get the person's name
function Person:getName()
    return self.name
end

-- Method to get the person's age
function Person:getAge()
    return self.age
end

-- Method to set the person's age
function Person:setAge(newAge)
    self.age = newAge
end

-- Method to have the person speak
function Person:speak()
    print("Hello, my name is " .. self.name .. " and I am " .. self.age .. " years old.")
end

-- Metamethod for string representation
function Person:__tostring()
    return "Person[name: " .. self.name .. ", age: " .. self.age .. "]"
end

-- Metamethod for addition (combining ages)
function Person:__add(other)
    local combinedAge = self.age + other.age
    return Person:new("Combined", combinedAge)
end

-- Metamethod for comparison (equality)
function Person:__eq(other)
    return self.name == other.name and self.age == other.age
end

-- Create instances
local person1 = Person:new("Alice", 30)
local person2 = Person:new("Bob", 25)

-- Test the methods
person1:speak()
person2:speak()

print("\nString representations:")
print(person1)
print(person2)

print("\nTesting addition metamethod:")
local combined = person1 + person2
print(combined)

print("\nTesting equality metamethod:")
local person3 = Person:new("Alice", 30)
print("person1 == person3: " .. tostring(person1 == person3))
print("person1 == person2: " .. tostring(person1 == person2))

return Person