from errors import divide

def average(a: Int, b: Int, c: Int) raises -> Int:
    return divide(a + b + c, 3)

def halve(a: Int) -> Int:
    return a // 2


def main() raises:
    print(average(2, 4, 6), halve(8))
