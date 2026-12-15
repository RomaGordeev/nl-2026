# Слайд 17. Distributed: отдельные процессы со своей памятью.
# Запуск: julia src/17_distributed.jl

using Distributed

# Запоминаем только тех workers, которых создали сами.
new_workers = addprocs(2)
try
    println("Созданные worker-процессы: ", new_workers)
    @everywhere square(x) = x^2

    results = pmap(square, 1:10)
    println("pmap(square, 1:10) = ", results)
    @assert results == [1, 4, 9, 16, 25, 36, 49, 64, 81, 100]
finally
    # Завершаем только вновь созданные worker-процессы.
    rmprocs(new_workers)
end
