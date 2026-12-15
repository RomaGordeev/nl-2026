# Слайд 14. Анализ метода и стадий компиляции Julia.

using InteractiveUtils

f(x::Int) = x * x + 1
f(x::Float64) = x / 2

println("typeof(5) = ", typeof(5))
println("methods(f):")
println(methods(f))
println("@which f(5): ", @which f(5))

# Сокращённый вывод lowered IR — не печатаем огромный LLVM/native dump.
println("Lowered IR для f(::Int):")
println(first(code_lowered(f, (Int,))))
println("Типизированный IR для f(::Int):")
typed = code_typed(f, (Int,))
println(first(typed))

# Команды для самостоятельного исследования из REPL:
# @code_lowered f(5)
# @code_typed f(5)
# @code_llvm f(5)
# @code_native f(5)
# @code_warntype f(5)
