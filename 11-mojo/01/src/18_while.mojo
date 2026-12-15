# Слайд 18: Поток управления: while (1)
def main() raises:
    var n: Int = 0
    while n < 3:
        print("n =", n)
        n += 1
    else:
        print("W/o break\n")

    var k: Int = 0
    while k < 5:
        if k == 2:
            print("k = 2!!")
            break
        print("k =", k)
        k += 1
    else:
        print("W break")
