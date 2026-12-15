# Слайд 12. Макросы и разрешение имени в месте вызова (esc).

macro sayhello(name)
    # esc(name) оставляет выражение name в области видимости вызывающего кода.
    return :(println("Hello, ", $(esc(name))))
end

@sayhello "Julia"
person = "Арина"
@sayhello person  # Переменная person берётся из контекста вызова.

expanded = macroexpand(@__MODULE__, :(@sayhello "World"))
println("Macro expansion: ", expanded)

@assert 2 + 2 == 4
