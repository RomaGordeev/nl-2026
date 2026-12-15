; Тема: Векторы, строки и ассоциативные списки
; Запуск из корня: plt-r5rs 02/src/02_collections.scm
; Ожидаемый вывод:
; #(10 99 30)
; "Scheme!"
; 95
; #f
;
; Вектор индексируется, список обходится по связям.
; Ассоциативный список — простой словарь с линейным поиском.
; В R5RS нет встроенного стандартизованного hash-table или системы generics.
(define v (vector 10 20 30))
(vector-set! v 1 99)
(write v) (newline)
(write (string-append "Scheme" "!")) (newline)
(write (cdr (assoc 'score '((name . "Ada") (score . 95))))) (newline)
(write (assoc 'missing '((score . 95)))) (newline)
