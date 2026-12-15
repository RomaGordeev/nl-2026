# Слайд 3: Объектно-ориентированный подход: struct
struct Rectangle:
    var width: Float64
    var height: Float64
    var _scale_count: Int

    def __init__(out self, width: Float64, height: Float64):
        self.width = width
        self.height = height
        self._scale_count = 0

    def area(self) -> Float64:
        return self.width * self.height

    def scale(mut self, factor: Float64):
        self.width *= factor
        self.height *= factor
        self._scale_count += 1

def main():
    var r = Rectangle(3.0, 4.0)
    print("Площадь:", r.area())
    r.scale(2.0)
    print("После scale:", r.area())
    print("Вызовов scale:", r._scale_count)
