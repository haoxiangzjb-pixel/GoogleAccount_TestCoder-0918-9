# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Выводим заголовок
  stdout.write "   |"
  for i in 1..size:
    var s = $i
    while s.len < 4:
      s = " " & s
    stdout.write s
  echo ""
  
  # Выводим разделитель
  stdout.write "---|"
  for i in 1..size:
    stdout.write "----"
  echo ""
  
  # Выводим строки таблицы
  for i in 1..size:
    var s = $i
    while s.len < 3:
      s = " " & s
    stdout.write s & "|"
    for j in 1..size:
      var product = $(i * j)
      while product.len < 4:
        product = " " & product
      stdout.write product
    echo ""

# Пример использования
printMultiplicationTable(10)