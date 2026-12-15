# Слайд 18: Поток управления: while (2)
def main():
    var p: Int = 0
    while p < 6:
        p += 1
        if p % 2 == 0:
            continue
        print("odd -", p)
    else:
        print("W continue\n")

    var m: Int = 10
    while m < 5:
        print("m =", m)
        m += 1
    else:
        print("W False")
