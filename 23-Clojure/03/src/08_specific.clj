;; 08. Специфические конструкции: метаданные, динамические переменные
(def ^:dynamic *level* 1)
(defn show [] *level*)
(println (show) (binding [*level* 5] (show)))

(println (meta (with-meta [1 2] {:source "test"})))
(defn- secret [] 1)
(println (:private (meta #'secret)))

(comment
  (println "этот блок не выполняется, но удобен для заметок в REPL"))
