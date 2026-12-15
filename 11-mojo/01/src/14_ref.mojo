# Слайд 14: Соглашения о передаче аргументов: ref
def get_first[T: Copyable](ref data: List[T]) -> ref[data[0]] T:
    return data[0]
def main():
    var data: List[Int] = [1, 2]
    ref first = get_first(data) # mutable
    first = 7
    print(data[0])
