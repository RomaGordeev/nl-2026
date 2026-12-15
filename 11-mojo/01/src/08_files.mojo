# Слайд 8: Ввод/вывод: файлы
from std.os import path

def main() raises:
    var filename: String = "example.txt"

    with open(filename, "w") as f:
        f.write("Привет из Mojo!\n")
        f.write("Вторая строка.\n")

    if path.exists(filename):
        print("Файл создан:", filename)

    with open(filename, "r") as f:
        var content = f.read()
        print("Содержимое файла:")
        print(content)
