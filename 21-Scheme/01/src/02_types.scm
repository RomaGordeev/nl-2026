; Тема: Типы и точная арифметика
; Запуск из корня: plt-r5rs 01/src/02_types.scm
; Ожидаемый вывод:
; (#t #t)
; #t
; 1/2
; 4+6i
; 42
; #f
;
; Тип принадлежит значению. Одна переменная может хранить разные типы.
; Числовая башня: целые, рациональные, действительные, комплексные.
; Полнота числовой башни зависит от реализации; Racket поддерживает эти примеры.
(define value 10)
(write (list (number? value) (exact? value))) (newline)
(set! value "Scheme")
(write (string? value)) (newline)
(write (+ 1/3 1/6)) (newline)
(write (+ 1+2i 3+4i)) (newline)
(write (string->number "42")) (newline)
(write (string->number "abc")) (newline)
