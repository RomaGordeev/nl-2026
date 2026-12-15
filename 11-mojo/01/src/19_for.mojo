# Слайд 19: Поток управления: for (1)
def main():
    for i in range(5):
        print("i =", i)
    var x = ["A", "B", "C"]
    for i in x:
        print(i)
    var y = ["a", "b", "c", "d"]
    for i in y:
        if i == "d":
            print("Find d")
            break
    for i in range(6):
        if i % 2 == 0:
            continue
        print("odd -", i)
