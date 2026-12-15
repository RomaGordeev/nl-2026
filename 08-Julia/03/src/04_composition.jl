# Слайд 4. Композиция и иерархия абстрактных типов.

abstract type Shape end

struct Point
    x::Float64
    y::Float64
end

struct Circle <: Shape
    center::Point       # Circle содержит Point: композиция.
    radius::Float64
end

c = Circle(Point(0.0, 0.0), 5.0)
println("Центр круга: ", c.center)
println("Радиус: ", c.radius)
println("Circle <: Shape = ", Circle <: Shape)

# Для конкретных типов нельзя написать 'struct SubPoint <: Point'.
# Поведение можно задавать отдельно, через методы.
area(c::Circle) = π * c.radius^2
println("Площадь круга: ", area(c))
