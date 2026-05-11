# Crystal класс для управления очередью (Queue)
class QueueManager(T)
  @queue : Array(T)

  def initialize
    @queue = [] of T
  end

  # Добавить элемент в конец очереди
  def enqueue(item : T) : Nil
    @queue << item
  end

  # Удалить и вернуть первый элемент из очереди
  def dequeue : T?
    @queue.shift?
  end

  # Посмотреть первый элемент без удаления
  def peek : T?
    @queue.first?
  end

  # Проверить, пуста ли очередь
  def empty? : Bool
    @queue.empty?
  end

  # Получить размер очереди
  def size : Int32
    @queue.size
  end

  # Очистить очередь
  def clear : Nil
    @queue.clear
  end

  # Вернуть массив всех элементов
  def to_a : Array(T)
    @queue.dup
  end
end

# Пример использования
if __FILE__ == $0
  queue = QueueManager(Int32).new
  
  puts "Добавляем элементы: 1, 2, 3"
  queue.enqueue(1)
  queue.enqueue(2)
  queue.enqueue(3)
  
  puts "Размер очереди: #{queue.size}"
  puts "Первый элемент: #{queue.peek}"
  
  puts "Извлекаем: #{queue.dequeue}"
  puts "Теперь размер: #{queue.size}"
  
  puts "Все элементы: #{queue.to_a}"
  
  queue.clear
  puts "Очередь пуста? #{queue.empty?}"
end
