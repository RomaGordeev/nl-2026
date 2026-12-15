# Слайд 7: Параметризованные типы: Pair[T]
struct Pair[T: Comparable & Copyable & Deinitable]:
    var left: Self.T
    var right: Self.T

    def __init__(out self, left: Self.T, right: Self.T):
        self.left = left.copy()
        self.right = right.copy()

    def max(self) -> Self.T:
        if self.left > self.right:
            return self.left.copy()
        return self.right.copy()


def main():
    var p = Pair[Int](3, 7)
    print(p.max())
