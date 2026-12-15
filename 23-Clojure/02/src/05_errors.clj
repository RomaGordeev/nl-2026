;; 05. Исключения
(println (try (/ 1 0)
              (catch ArithmeticException e (ex-message e))
              (finally (println "finally"))))

(println (try (throw (ex-info "Некорректный возраст" {:age -5}))
              (catch clojure.lang.ExceptionInfo e (ex-data e))))

(println (try (Integer/parseInt "abc")
              (catch NumberFormatException _ :not-a-number)))
