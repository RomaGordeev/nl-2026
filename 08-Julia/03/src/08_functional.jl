# Слайд 8. Функции высшего порядка: map, filter, reduce.

numbers = [1, 2, 3, 4, 5]
squares = map(x -> x^2, numbers)
even = filter(iseven, numbers)
total = reduce(+, numbers)

println("numbers = ", numbers)
println("map(x -> x^2, numbers) = ", squares)
println("filter(iseven, numbers) = ", even)
println("reduce(+, numbers) = ", total)

# Функции — значения первого класса.
operation = abs
println("operation(-7) = ", operation(-7))
