# Слайд 8: Гибкие ограничения на типы
def show(x: Some[Writable]):
    print(x)


@fieldwise_init
struct Box[T: Copyable & Deinitable]:
    var value: Self.T

    def print_if_writable(self) where conforms_to(Self.T, Writable):
        print(self.value)


def main():
    show(7)
    Box[Int](5).print_if_writable()
