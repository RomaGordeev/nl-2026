# Слайд 12. Множество Set.

numbers = Set([1, 2, 2, 3])
println("Количество уникальных чисел: ", length(numbers)) # 3
println("2 принадлежит множеству: ", 2 in numbers)       # true
push!(numbers, 4)
println("Добавили 4: ", 4 in numbers)                    # true
