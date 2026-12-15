# Слайд 5: Refinement и композиция трейтов
trait Shape:
    def area(self) -> Float64:
        ...

trait NamedShape(Shape):  # наследуем Shape
    def name(self) -> String:
        ...

@fieldwise_init
struct Circle(NamedShape, Copyable):
    var radius: Float64
    def area(self) -> Float64:
        return 3.14159 * self.radius ** 2
    def name(self) -> String:
        return "Circle"

def print_info[T: Shape & Copyable](shape: T):  # композиция трейтов
    print(shape.area())

# Функции первого класса
def double(x: Int) -> Int:
    return x * 2

def apply[F: def(Int) -> Int, //](f: F, x: Int) -> Int:
    return f(x)

def main():
    var circle = Circle(2.0)
    print(circle.name())
    print_info(circle)
    print(apply(double, 5))  # 10
