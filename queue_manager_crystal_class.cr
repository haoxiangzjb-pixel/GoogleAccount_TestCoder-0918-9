# Crystal class for managing a queue
class Crystal
  def initialize
    @queue = [] of Int32 | String | Float64 # Can store different types of data
  end

  # Add an element to the back of the queue
  def enqueue(element)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    end
    @queue.shift
  end

  # Return the front element without removing it
  def peek
    if @queue.empty?
      raise "Queue is empty"
    end
    @queue.first
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Return the size of the queue
  def size
    @queue.size
  end

  # Display all elements in the queue
  def display
    puts "Queue contents: #{@queue}"
  end
end

# Example usage:
# queue = Crystal.new
# queue.enqueue(1)
# queue.enqueue(2)
# queue.enqueue(3)
# queue.display # Output: Queue contents: [1, 2, 3]
# puts queue.dequeue # Output: 1
# puts queue.size # Output: 2