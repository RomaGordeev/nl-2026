# Слайд 14: Соглашения о передаче аргументов: out
def make_int(out result: Int):
    result = 42
def main():
    var x = make_int()
    print(x) # 42
