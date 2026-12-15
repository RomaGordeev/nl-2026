# Запуск примеров третьей презентации в отдельных Julia-процессах.
# Примеры с одинаковыми именами типов поэтому не конфликтуют.
#
# julia src/main.jl                     — слайды 2–16
# julia src/main.jl --with-distributed  — также слайд 17 (создаст workers)

examples = [
    "02_paradigms.jl",
    "03_structs.jl",
    "04_composition.jl",
    "05_constructors.jl",
    "06_interfaces.jl",
    "07_custom_iteration.jl",
    "08_functional.jl",
    "09_do_blocks.jl",
    "10_comprehensions.jl",
    "11_expr_ast.jl",
    "12_macros.jl",
    "13_function_vs_macro.jl",
    "14_introspection.jl",
    "15_type_stability.jl",
    "16_ccall.jl",
]

if "--with-distributed" in ARGS
    push!(examples, "17_distributed.jl")
end

julia = Base.julia_cmd()
failed = String[]
for file in examples
    path = joinpath(@__DIR__, file)
    println("\n", "="^70)
    println("Слайд ", first(split(file, '_')), " — ", file)
    println("="^70)
    flush(stdout)
    try
        run(`$julia $path`)
    catch err
        push!(failed, file)
        println(stderr, "Ошибка в ", file, ": ", sprint(showerror, err))
    end
end

if isempty(failed)
    println("\nВсе выбранные примеры завершены без ошибок.")
else
    error("Не удалось запустить: " * join(failed, ", "))
end
