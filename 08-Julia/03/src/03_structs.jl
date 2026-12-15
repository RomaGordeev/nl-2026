# Слайд 3. Неизменяемые и изменяемые структуры.

struct Point
    x::Float64
    y::Float64
end

p = Point(1.0, 2.0)
println("Point: ", p)

# Переназначить поле immutable-структуры нельзя.
try
    p.x = 5.0
catch err
    println("p.x = 5.0 -> ", typeof(err), " (ожидаемая ошибка)")
end

mutable struct Counter
    value::Int
end

c = Counter(0)
alias = c       # Два имени связаны с одним изменяемым объектом.
c.value += 1
println("Counter.value = ", c.value)
println("alias.value   = ", alias.value)
