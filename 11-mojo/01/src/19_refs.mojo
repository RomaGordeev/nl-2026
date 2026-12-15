# Слайд 19: Поток управления: for (2)
def main():
    for i in range(5):
        print("i =", i)
    else:
        print("W/o break")
    var values = [1, 4, 7, 3, 6, 11]
    for ref value in values:
        if value % 2 != 0:
            value -= 1
    for i in values:
        print(i)
