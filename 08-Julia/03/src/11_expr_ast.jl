# Слайд 11. Представление кода как синтаксического дерева.

ex = :(x + y * 2)
println("Выражение: ", ex)
println("Тип: ", typeof(ex))
println("ex.head: ", ex.head)
println("ex.args: ", ex.args)
println("Структура AST через dump:")
dump(ex)

parsed = Meta.parse("x + 1")
println("Meta.parse(\"x + 1\") = ", parsed)

# eval выполняет выражения в пространстве имён модуля; для обычной
# программной логики его использовать не следует.
