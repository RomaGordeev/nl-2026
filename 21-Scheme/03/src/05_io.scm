; Тема: Порты и чтение данных
; Запуск из корня: plt-r5rs 03/src/05_io.scm
; Ожидаемый вывод:
; (10 20 (hello scheme))
;
; R5RS не различает регистр символов: Scheme читается как scheme.
; Регистр внутри строк сохраняется.
; read читает одно Scheme-значение, а не вычисляет его как программу.
; Для файла используйте call-with-input-file: процедура получает порт,
; при нормальном возврате он закрывается. Не путать это с гарантией закрытия
; при любом переходе call/cc; для сложных переходов нужен свой протокол.
(define (read-all port)
  (let loop ((acc '()))
    (let ((x (read port)))
      (if (eof-object? x) (reverse acc) (loop (cons x acc))))))
(write (read-all (current-input-port))) (newline)
; Ввод для показа: 10 20 (hello Scheme), затем EOF.
