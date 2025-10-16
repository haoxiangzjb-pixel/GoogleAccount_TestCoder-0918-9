proc printMultiplicationTable() =
  # Вывод заголовка
  stdout.write "   "
  for j in 1..10:
    stdout.write align($j, 4)
  stdout.write "\n"

  # Вывод строки разделителя
  stdout.write "   "
  for j in 1..10:
    stdout.write "----"
  stdout.write "\n"

  # Вывод строк таблицы
  for i in 1..10:
    stdout.write align($i, 2) & "|"
    for j in 1..10:
      stdout.write align($(i * j), 4)
    stdout.write "\n"

printMultiplicationTable()