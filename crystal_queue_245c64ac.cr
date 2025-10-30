class CrystalQueue
  def initialize
    @queue = [] of String
  end

  def enqueue(item : String)
    @queue << item
  end

  def dequeue : String?
    @queue.shift
  end

  def peek : String?
    @queue.first?
  end

  def size : Int32
    @queue.size
  end

  def empty? : Bool
    @queue.empty?
  end

  def display
    puts @queue.join(" -> ")
  end
end

# Example usage:
# queue = CrystalQueue.new
# queue.enqueue("First")
# queue.enqueue("Second")
# queue.enqueue("Third")
# queue.display # => First -> Second -> Third
# puts queue.dequeue # => First
# puts queue.size # => 2