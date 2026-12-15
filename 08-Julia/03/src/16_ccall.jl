# Слайд 16. FFI: вызов C-функции strlen из Julia.

# Cstring — аргумент C типа char*, Csize_t — тип результата size_t.
# На распространённых платформах strlen доступна из C runtime.
text = "hello"

len = @ccall strlen(text::Cstring)::Csize_t
len2 = ccall(:strlen, Csize_t, (Cstring,), text)
println("@ccall strlen(\"hello\") = ", len)
println("ccall(:strlen, ...)     = ", len2)
@assert len == 5
@assert len == len2

# @ccall существует начиная с Julia 1.5, а не только с Julia 1.11.
# Для иных нативных функций может требоваться путь к конкретной библиотеке.
