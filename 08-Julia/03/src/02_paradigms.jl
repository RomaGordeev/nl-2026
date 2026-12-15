# Слайд 2. Парадигмы программирования в Julia.

function demonstrate_paradigms()
    # Императивный стиль: изменяем локальную накопленную сумму.
    total = 0
    for x in 1:5
        total += x
    end
    println("Императивный подсчёт суммы: ", total)

    # Функциональный стиль: функция передаётся в map.
    println("Функциональный стиль: ", map(x -> x^2, 1:5))
end

demonstrate_paradigms()

# Типы и методы существуют отдельно друг от друга.
abstract type Figure end
struct Disk <: Figure
    radius::Float64
end

area(d::Disk) = π * d.radius^2
println("area(Disk(2.0)) = ", area(Disk(2.0)))
