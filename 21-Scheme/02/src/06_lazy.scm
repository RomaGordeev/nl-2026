; Тема: Отложенное вычисление
; Запуск из корня: plt-r5rs 02/src/06_lazy.scm
; Ожидаемый вывод:
; 0
; 42
; 42
; 1
;
; Scheme обычно вычисляет аргументы до вызова процедуры (eager evaluation).
; delay создаёт promise, force вычисляет и запоминает его результат.
(define calls 0)
(define p (delay (begin (set! calls (+ calls 1)) (* 6 7))))
(write calls) (newline)
(write (force p)) (newline)
(write (force p)) (newline)
(write calls) (newline)
