# Слайд 10: Перехват ошибок и проверки
from errors import divide

def main() raises:
    var result: Int
    try:
        result = divide(10, 0)
    except e:
        print("Ошибка:", e)
    else:
        print("Успех:", result)
    finally:
        print("Готово")

    debug_assert(divide(10, 2) == 5, "неверное частное")
