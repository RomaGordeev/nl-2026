; Тема: Мини-программа: анализ оценок
; Запуск из корня: plt-r5rs 03/src/06_full_program.scm
; Ожидаемый вывод:
; (count 3 average 90)
; (error empty)
; (error invalid-grade)
;
; Полный конвейер: входные данные → валидация → агрегация → отчёт.
; Хвостовой обход не строит промежуточные списки. Рациональное среднее точное.
; Пустой ввод обрабатывается отдельно: деления на ноль не будет.
(define (summarize grades)
  (let loop ((xs grades) (total 0) (count 0))
    (cond ((null? xs)
           (if (= count 0) '(error empty)
               (list 'count count 'average (/ total count))))
          ((not (and (real? (car xs)) (<= 0 (car xs) 100)))
           '(error invalid-grade))
          (else (loop (cdr xs) (+ total (car xs)) (+ count 1))))))
(write (summarize '(80 90 100))) (newline)
(write (summarize '())) (newline)
(write (summarize '(80 "oops"))) (newline)
