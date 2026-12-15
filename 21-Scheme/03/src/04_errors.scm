; Тема: Проверка ввода и ошибки
; Запуск из корня: plt-r5rs 03/src/04_errors.scm
; Ожидаемый вывод:
; (ok 5/2)
; (error division-by-zero)
; (error not-number)
;
; R5RS не стандартизует guard/raise: они есть в более поздних стандартах.
; Здесь явный результат (ok value) или (error reason), без исключений.
; Проверка идёт до деления; неподходящее значение не обрушит демонстрацию.
(define (safe-divide a b)
  (cond ((not (and (number? a) (number? b))) '(error not-number))
        ((zero? b) '(error division-by-zero))
        (else (list 'ok (/ a b)))))
(write (safe-divide 10 4)) (newline)
(write (safe-divide 10 0)) (newline)
(write (safe-divide "10" 2)) (newline)
