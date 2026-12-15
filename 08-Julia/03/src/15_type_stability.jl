# Слайд 15. Нестабильный тип результата, диагностика.

using InteractiveUtils

function unstable(flag::Bool)
    if flag
        return 1       # Int
    else
        return 1.0     # Float64
    end
end

function stable(flag::Bool)
    if flag
        return 1.0     # Float64
    else
        return 2.0     # Float64
    end
end

println("unstable(true) = ", unstable(true), " :: ", typeof(unstable(true)))
println("unstable(false) = ", unstable(false), " :: ", typeof(unstable(false)))
println("stable(true) = ", stable(true))
println("Вывод типов для нестабильной функции:")
@code_warntype unstable(true)
println("Вывод типов для стабильной функции:")
@code_warntype stable(true)

# Type stability определяется типами входных аргументов, а не их значениями.
