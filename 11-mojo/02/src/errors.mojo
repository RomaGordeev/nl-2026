# Слайд 9: Обработка ошибок в Мојо
def divide(a: Int, b: Int) raises -> Int:
    if b == 0:
        raise Error("деление на ноль")
    if b < 0:
        raise Error("делитель не может быть отрицательным")
    return a // b
