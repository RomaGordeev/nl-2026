; Тема: Обработка коллекций без мутации
; Запуск из корня: plt-r5rs 02/src/03_pipeline.scm
; Ожидаемый вывод:
; (2 4 6)
; 56
;
; Собственные filter и fold-left: они не входят в базовый R5RS.
; Функции работают с любыми подходящими значениями без параметров типов.
; Совместимость операций проверяется во время выполнения.
(define (keep? pred xs)
  (cond ((null? xs) '())
        ((pred (car xs)) (cons (car xs) (keep? pred (cdr xs))))
        (else (keep? pred (cdr xs)))))
(define (fold-left f acc xs)
  (if (null? xs) acc (fold-left f (f acc (car xs)) (cdr xs))))
(define selected (keep? even? '(1 2 3 4 5 6)))
(write selected) (newline)
(write (fold-left + 0 (map (lambda (x) (* x x)) selected))) (newline)
