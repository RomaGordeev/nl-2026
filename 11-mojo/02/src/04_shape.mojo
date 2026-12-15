# Слайд 4: Trait — контракт поведения
trait Shape:
    def area(self) -> Float64:
        ...
    def perimeter(self) -> Float64:
        ...

struct Rectangle(Shape):
    var width: Float64
    var height: Float64

    def __init__(out self, width: Float64, height: Float64):
        self.width = width
        self.height = height

    def area(self) -> Float64:
        return self.width * self.height

    def perimeter(self) -> Float64:
        return 2 * (self.width + self.height)


def describe[T: Shape](shape: T):
    print("Площадь:", shape.area(), "Периметр:", shape.perimeter())


def main():
    var r = Rectangle(3.0, 4.0)
    describe(r)
