; Тема: Продолжение и досрочный выход
; Запуск из корня: plt-r5rs 03/src/02_continuations.scm
; Ожидаемый вывод:
; -3
; #f
;
; call/cc передаёт процедуре текущее продолжение как значение.
; Вызов exit возвращает результат в точку call/cc, минуя оставшийся обход.
; Здесь показан только escape-сценарий; продолжения допускают и повторный вход.
(define (first-negative xs)
  (call-with-current-continuation
    (lambda (exit)
      (for-each (lambda (x) (if (< x 0) (exit x) #f)) xs)
      #f)))
(write (first-negative '(1 2 -3 -4))) (newline)
(write (first-negative '(1 2 3))) (newline)
