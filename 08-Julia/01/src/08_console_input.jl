# Слайд 8. Консольный ввод: короткий самостоятельный пример.
# Запуск: julia 08_console_input.jl

print("Как вас зовут? ")
name = readline()
println("Привет, ", isempty(strip(name)) ? "Julia" : strip(name), "!")
