from mymodule import MyPair
from mymodule import MyPair as Pair
import mymodule as m

def main():
    var p = MyPair(2, 4)
    var p3 = Pair(5, 6)
    var p2 = m.MyPair(1, 1)


    print(p.first, p2.second, p3.first)
