; Тема: dynamic-wind и управление ресурсами
; Запуск из корня: plt-r5rs 03/src/03_resources.scm
; Ожидаемый вывод:
; acquire
; release
; done
;
; GC управляет памятью, но не заменяет протокол освобождения ресурсов.
; dynamic-wind вызывает before при входе и after при выходе, включая
; переходы продолжениями. При повторном входе before выполнится снова.
; Здесь журнал моделирует захват/освобождение, реальный файл не создаётся.
(write
 (call-with-current-continuation
  (lambda (exit)
   (dynamic-wind
    (lambda () (display "acquire") (newline))
    (lambda () (exit 'done))
    (lambda () (display "release") (newline))))))
(newline)
