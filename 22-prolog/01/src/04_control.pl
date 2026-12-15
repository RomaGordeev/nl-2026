:- ensure_loaded('01_family.pl').

% Логическое И: запятая. Логическое ИЛИ: точка с запятой.
adult_student(Age, Status) :-
    Age >= 18,
    Status = student.

% Условное выражение (If -> Then ; Else).
classify_age(Age, Category) :-
    ( Age >= 18 -> Category = adult ; Category = minor ).

% Поиск всех решений вместо явного цикла.
all_descendants(Person, Descendants) :-
    findall(Descendant, ancestor(Person, Descendant), Descendants).

% Генератор элементов; member/2 допускает перебор ответов.
select_even(List, Even) :-
    member(Even, List),
    0 is Even mod 2.
