# Слайд 14: Соглашения о передаче аргументов: read (по умолчанию)
def length[T: Copyable](s: List[T]) -> Int:
    return len(s)

def main():
    var values: List[Int] = [1, 2]
    print(length(values))
