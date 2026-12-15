# Слайд 7. Пользовательский итерируемый тип Squares.

struct Squares
    n::Int
end

# Метод возвращает (значение, новое состояние) или nothing.
Base.iterate(s::Squares, state=1) =
    state > s.n ? nothing : (state^2, state + 1)

Base.length(s::Squares) = s.n

s = Squares(5)
println("Длина Squares(5): ", length(s))
println("Квадраты в цикле for:")
for x in s
    println(x)
end

# Не меняли for: реализовали существующий протокол iterate.
