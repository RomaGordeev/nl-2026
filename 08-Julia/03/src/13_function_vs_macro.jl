# Слайд 13. Обычная функция vs макрос: значение vs синтаксис.

inspect_value(x) = println("Функция получила значение: ", x)

macro inspect_code(expression)
    # QuoteNode сохраняет AST аргумента, не выполняя его.
    return :(println("Макрос получил синтаксис: ", $(QuoteNode(expression))))
end

x = 10
inspect_value(x + 1)  # Выведет 11.
@inspect_code x + 1     # Выведет синтаксис :(x + 1).

# Макросы не обязательно быстрее функций: они решают другую задачу.
