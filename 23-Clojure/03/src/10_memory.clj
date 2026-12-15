;; 10. Память: persistent-структуры и transients
(def v1 (vec (range 1000000)))
(def v2 (conj v1 :new))             ; новая версия делит структуру со старой
(println (count v1) (count v2))

(def t (transient []))
(println (persistent! (conj! (conj! t 1) 2)))
