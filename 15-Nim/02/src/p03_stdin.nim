# Отдельный пример консольного ввода. Запуск из 02/src: nim c -r p03_stdin.nim
when isMainModule:
  stdout.write("Введите строку: ")
  stdout.flushFile()
  var line: string
  if stdin.readLine(line):
    echo "Вы ввели: ", line
  else:
    echo "Конец ввода."
