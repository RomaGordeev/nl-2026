; Тема: Условия и короткое замыкание
; Запуск из корня: plt-r5rs 01/src/04_control.scm
; Ожидаемый вывод:
; yes
; yes
; #f
; positive
;
; Только #f ложно. Ноль и пустой список истинны.
; if — специальная форма: вычисляет лишь выбранную ветвь.
; Порядок вычисления аргументов обычной процедуры в R5RS не задан.
(write (if 0 'yes 'no)) (newline)
(write (if '() 'yes 'no)) (newline)
(write (and #f (/ 1 0))) (newline)
(write (cond ((< 5 0) 'negative) ((= 5 0) 'zero) (else 'positive))) (newline)
