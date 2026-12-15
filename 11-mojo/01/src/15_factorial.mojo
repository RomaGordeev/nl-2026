# Слайд 15: Функции: рекурсия
def factorial(n: Int) -> Int:
    if n <= 1:
        return 1
    return n * factorial(n - 1)

def main():
    print(factorial(5)) # 120
