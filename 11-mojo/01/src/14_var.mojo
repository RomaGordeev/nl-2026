# Слайд 14: Соглашения о передаче аргументов: var
def consume(var s: String):
    s += "!"; print(s)
def main():
    var greeting = "Hello"
    consume(greeting) # Hello!
    print(greeting) # Hello
