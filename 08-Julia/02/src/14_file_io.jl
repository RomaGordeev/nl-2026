# Слайд 14. Работа с файлами без изменения пользовательских файлов.
# mktemp() создаёт временный файл и удаляет его после блока.

mktemp() do path, io
    println(io, "Hello, Julia!")
    flush(io)

    println("Чтение всего файла:")
    text = read(path, String)
    print(text)

    println("Построчно:")
    for line in eachline(path)
        println(line)
    end
end
