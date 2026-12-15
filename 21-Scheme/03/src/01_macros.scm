; Тема: Гигиенические макросы
; Запуск из корня: plt-r5rs 03/src/01_macros.scm
; Ожидаемый вывод:
; (20 10)
;
; syntax-rules преобразует синтаксис, а не значения аргументов.
; Временное имя temp не захватывает одноимённую переменную пользователя.
; Обычная функция не могла бы переставить привязки вызывающего кода.
(define-syntax swap!
  (syntax-rules ()
    ((_ a b) (let ((temp a)) (set! a b) (set! b temp)))))
(let ((temp 10) (other 20))
  (swap! temp other)
  (write (list temp other)) (newline))
