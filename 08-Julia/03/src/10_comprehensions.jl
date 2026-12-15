# Слайд 10. Массивы-comprehensions и ленивые generators.

squares = [x^2 for x in 1:5]
even_sq = [x^2 for x in 1:10 if iseven(x)]
println("squares = ", squares)
println("even_sq = ", even_sq)

# Генератор не создаёт миллион элементов в памяти заранее.
g = (x^2 for x in 1:1_000_000)
println("typeof(g) = ", typeof(g))
println("Первые 5 элементов g: ", collect(Iterators.take(g, 5)))
println("sum(x^2 for x in 1:1000) = ", sum(x^2 for x in 1:1000))
