# Слайд 7: Ввод/вывод: argv()
from std.sys import argv

def main() raises:
    var args = argv()
    for arg in args:
        print(arg)
