# Слайд 6: Параметризованные функции: [] vs ()
def max_value[T: Comparable & Copyable](a: T, b: T) -> T:
    if a > b:
        return a.copy()
    return b.copy()

def main():
    print(max_value(3, 7))          # T выведен как Int
    print(max_value("a", "b"))      # T выведен как String
    print(max_value(3.0, 4))        # T выведен как Float64, 4 -> 4.0
    # print(max_value(4, 3.0))      # ошибка компиляции: T уже Int, Float -> Int неявно не работает
