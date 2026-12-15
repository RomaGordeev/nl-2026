; Тема: Пары, списки и разделение структуры
; Запуск из корня: plt-r5rs 02/src/01_pairs.scm
; Ожидаемый вывод:
; (1 2 3)
; #t
; (1 . 2)
; (1 3 3)
;
; Список — цепочка пар; car возвращает голову, cdr — хвост.
; cons создаёт одну пару и может разделять существующий хвост.
; cons не копирует весь список. list-ref требует прохода по цепочке.
(define tail (list 2 3))
(define xs (cons 1 tail))
(write xs) (newline)
(write (eq? (cdr xs) tail)) (newline)
(write (cons 1 2)) (newline)
(write (list (car xs) (length xs) (list-ref xs 2))) (newline)
; (car '()) ; ошибка: пустой список не пара.
