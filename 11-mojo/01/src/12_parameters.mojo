# Слайд 12: Функции: аргументы и параметры
# [size: Int] — параметр
# (x: Int)    — аргумент

def add(a: Int, b: Int) -> Int: # только аргументы
    return a + b

def get_max_size[size: Int]() -> Int: # только параметр
    return size * 2

def make_array[size: Int](x: Int) -> Int: # и аргумент,
    return x * size                       # и параметр

def main():
    print(add(2, 3), get_max_size[3](), make_array[3](2))
