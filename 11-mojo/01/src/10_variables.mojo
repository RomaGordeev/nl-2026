# Слайд 10: Переменные (1)
def main() raises:
    var a: Int = 10
    var b: Int
    b = 3
    #var b ERROR
    var c = 10
    print("+:", a + b)
    print("//:", a // b)
    print("%:", a % b)
    print(">:", a > b)
    print("&:", (a > b) and (b > 0))
    var i: Int = 42
    var f: Float64 = Float64(i)      # Int -> Float64
    var s: String = String(i)        # Int -> String
    print(c, f, s)
