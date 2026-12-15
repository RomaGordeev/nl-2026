;; 03. Переменные, области видимости, неизменяемость
(def language "Clojure")                 ; глобальное имя (Var)

(let [x 10
      y (* x 2)]                         ; локальные значения
  (println "x + y =" (+ x y))
  (let [x 100]                           ; затенение x
    (println "внутренний x =" x))
  (println "внешний x =" x))
;; (println y) — ошибка: y видно только внутри let

(def v [1 2 3])
(def v2 (conj v 4))                      ; новая коллекция
(println "v =" v "v2 =" v2)              ; v не изменился

(def ^:dynamic *level* 1)
(defn show-level [] (println "level =" *level*))
(show-level)
(binding [*level* 5] (show-level))       ; временная замена значения
