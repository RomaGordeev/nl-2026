; Тема: Процедуры как значения
; Запуск из корня: plt-r5rs 01/src/05_functions.scm
; Ожидаемый вывод:
; 25
; (1 4 9 16)
; 10
;
; lambda создаёт процедуру; define даёт ей имя.
; Процедуры можно передавать аргументами и возвращать как значения.
(define (compose f g) (lambda (x) (f (g x))))
(define square (lambda (x) (* x x)))
(write ((compose square (lambda (x) (+ x 1))) 4)) (newline)
(write (map square '(1 2 3 4))) (newline)
(write (apply + '(1 2 3 4))) (newline)
