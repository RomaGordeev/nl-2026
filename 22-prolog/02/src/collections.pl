:- module(collections, [collection_examples/3]).

collection_examples(UniqueSorted, Age, First) :-
    Values = [3, 1, 3, 2, 1],
    sort(Values, UniqueSorted),
    Person = person{name:"Анна", age:20},
    get_dict(age, Person, Age),
    Values = [First|_].
