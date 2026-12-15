;; 07. Макросы
(defmacro unless [test & body]
  `(if (not ~test) (do ~@body)))

(unless false (println "выполнено"))
(println (macroexpand '(unless false (println "hi"))))
(println (eval (list '+ 1 2)))      ; код — это данные
