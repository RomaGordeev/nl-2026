# Слайд 14: Соглашения о передаче аргументов: mut
def double_it(mut x: Int):
    x *= 2

def main():
    var x = 3
    double_it(x)
    print(x)
