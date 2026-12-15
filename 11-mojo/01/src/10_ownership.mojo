# Слайд 10: Переменные (2): владение
def consume(var s: String):
    print(s)

def main():
    var s1: String = "hello"
    var s2 = s1.copy()
    s2 += " World"
    print("s1:", s1)
    print("s2:", s2)

    consume(s1^)     # ^ передаёт владение
    # print(s1)      # ERROR
    print("s2:", s2)
