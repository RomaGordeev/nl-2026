# Слайд 5. Внешние и внутренние конструкторы.

struct Point
    x::Float64
    y::Float64
end

# Внешний конструктор, принимающий вещественные числа.
Point(x::Real, y::Real) = Point(Float64(x), Float64(y))

p = Point(1, 2)
println("Point(1, 2) = ", p)

struct Positive
    value::Float64

    # Первый внутренний конструктор — проверка инварианта.
    function Positive(x::Real)
        x > 0 || throw(ArgumentError("must be > 0"))
        new(Float64(x))
    end

    # Второй внутренний конструктор — разбор строки с той же проверкой.
    Positive(s::AbstractString) = Positive(parse(Float64, s))
end

println("Positive(2.5) = ", Positive(2.5))
println("Positive(\"3\") = ", Positive("3"))
try
    Positive(-1)
catch err
    println("Positive(-1) -> ", typeof(err), ": ", sprint(showerror, err))
end
