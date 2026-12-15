# Слайд 10. export, using и import.

module DemoTools
export square  # Объявляет имя частью экспортируемого API модуля.

square(x) = x^2
cube(x) = x^3
end

# using .DemoTools делает экспортированное square доступным без префикса.
using .DemoTools
println("square(4) = ", square(4))

# Неэкспортированную функцию тоже можно вызвать с квалификацией.
println("DemoTools.cube(3) = ", DemoTools.cube(3))

# import .DemoTools: cube разрешает объявить новый метод cube без префикса.
import .DemoTools: cube
cube(s::AbstractString) = repeat(s, 3)
println("cube(\"ha\") = ", cube("ha"))
