# Управление потоком: условия и циклы
proc run*() =
  echo "=== 09. Управление потоком ==="
  for i in 0..4:
    if i mod 2 == 0:
      echo i, " - чётное"
    else:
      echo i, " - нечётное"

  var n = 5
  while n > 0:
    echo "n = ", n
    dec n

  case n
  of 0: echo "ноль"
  of 1..5: echo "от 1 до 5"
  else: echo "другое"

  # Слайд 14. Компилятор выбирает одну из двух ветвей.
  when defined(release):
    echo "release"
  else:
    echo "debug"

  # Первая подходящая пара завершает оба цикла.
  block outer:
    for i in 0..10:
      for j in 0..10:
        if i * j == 20:
          echo i, " ", j
          break outer

when isMainModule:
  run()