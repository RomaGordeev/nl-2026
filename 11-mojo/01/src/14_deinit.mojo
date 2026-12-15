# Слайд 14: Соглашения о передаче аргументов: deinit
@fieldwise_init
struct Resource:
    var handle: Int
    def __deinit__(deinit self):
        print("Освобождён ресурс", self.handle)

def main():
    var r = Resource(1)
    print(r.handle)
