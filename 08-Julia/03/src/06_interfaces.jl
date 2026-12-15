# Слайд 6. Неформальные интерфейсы: поведение определяется методами.

# Эта функция работает с любым объектом, имеющим метод length.
count_elements(x) = length(x)

println("length(Vector) = ", count_elements([10, 20, 30]))
println("length(String) = ", count_elements("Julia"))

struct Packet
    items::Vector{Int}
end

# Добавляем поддержку существующей Base.length для нашего типа.
Base.length(p::Packet) = length(p.items)

p = Packet([1, 2, 3, 4])
println("length(Packet) = ", count_elements(p))
println("Есть length(Packet)? ", hasmethod(length, Tuple{Packet}))

# Другие интерфейсы могут требовать iterate, getindex, show и т. д.
# Никакого 'implements Iterable' для этого не нужно.
