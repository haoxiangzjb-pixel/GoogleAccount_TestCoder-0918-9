class Crystal
  def initialize
    @queue = [] of Object
  end

  # Add an element to the back of the queue
  def enqueue(element)
    @queue << element
    puts "Added #{element} to queue"
  end

  # Remove and return the front element of the queue
  def dequeue
    if @queue.empty?
      puts "Queue is empty, nothing to dequeue"
      return nil
    else
      element = @queue.shift
      puts "Removed #{element} from queue"
      return element
    end
  end

  # Return the front element without removing it
  def front
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      return @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    return @queue.empty?
  end

  # Get the size of the queue
  def size
    return @queue.size
  end

  # Display all elements in the queue
  def display
    if @queue.empty?
      puts "Queue is empty"
    else
      puts "Queue contents: #{@queue.join(' -> ')}"
    end
  end
end

# Example usage:
# queue_manager = Crystal.new
# queue_manager.enqueue(1)
# queue_manager.enqueue(2)
# queue_manager.enqueue(3)
# queue_manager.display
# queue_manager.dequeue
# queue_manager.display