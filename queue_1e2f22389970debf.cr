# Класс для управления очередью (Queue) на языке Crystal
class QueueManager(T)
  @items : Array(T)

  def initialize
    @items = [] of T
  end

  # Добавить элемент в конец очереди
  def enqueue(item : T) : Nil
    @items << item
  end

  # Удалить и вернуть первый элемент очереди
  # Возвращает nil, если очередь пуста
  def dequeue : T?
    @items.shift?
  end

  # Посмотреть первый элемент без удаления
  # Возвращает nil, если очередь пуста
  def peek : T?
    @items.first?
  end

  # Проверить, пуста ли очередь
  def empty? : Bool
    @items.empty?
  end

  # Получить размер очереди
  def size : Int32
    @items.size
  end

  # Очистить очередь
  def clear : Nil
    @items.clear
  end

  # Вернуть все элементы в виде массива
  def to_a : Array(T)
    @items.dup
  end
end

# Пример использования
if __FILE__ == $PROGRAM_NAME
  queue = QueueManager(Int32).new
  
  puts "Добавляем элементы: 10, 20, 30"
  queue.enqueue(10)
  queue.enqueue(20)
  queue.enqueue(30)
  
  puts "Размер очереди: #{queue.size}"
  puts "Первый элемент: #{queue.peek}"
  
  puts "Извлекаем элемент: #{queue.dequeue}"
  puts "Новый размер: #{queue.size}"
  
  puts "Очередь пуста? #{queue.empty?}"
  puts "Все элементы: #{queue.to_a}"
end
