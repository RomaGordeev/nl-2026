# Слайд 9. do-блок — функция, передаваемая первым аргументом.

result = map([1, 2, 3]) do x
    x^2
end
println("map ... do = ", result)
println("Эквивалент: ", map(x -> x^2, [1, 2, 3]))

# Пример с файлом: создаём его во временном каталоге,
# чтобы demo не зависело от наличия file.txt на диске.
mktempdir() do directory
    filename = joinpath(directory, "file.txt")
    open(filename, "w") do io
        println(io, "Hello from a do-block!")
    end

    open(filename) do io
        println("Прочитано из файла: ", strip(read(io, String)))
    end
end
