# Слайд 17: Поток управления: if / elif / else (1)
def main() raises:
    var score = 65
    if score >= 90:
        print("A")
    elif score >= 75:
        print("B")
    elif score >= 60:
        print("C")
    else:
        print("F")
    #Output C
    var n: Int = 7
    var parity: String = "even" if n % 2 == 0 else "odd"
    print(n, "-", parity) #7 - odd
