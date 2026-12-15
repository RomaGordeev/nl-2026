def numbers = [1, 2, 3, 4, 5]
int[] array = [1, 2, 3] as int[]
def uniqueNumbers = [1, 2, 2, 3] as Set

def user = [
    name: "Alice",
    age: 20
]

println "Numbers: $numbers"
println "Array: ${array.toList()}"
println "Set: $uniqueNumbers"
println "User: $user"
println "Name: ${user.name}"

def result = numbers
    .findAll { it % 2 == 0 }
    .collect { it * it }

println "Squares of even numbers: $result"
