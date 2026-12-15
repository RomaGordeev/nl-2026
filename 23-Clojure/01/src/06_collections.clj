;; 06. Коллекции
(def lst '(1 2 3))
(def vec1 [1 2 3])
(def m {:a 1 :b 2})
(def s #{1 2 3})

(println (conj lst 0) (conj vec1 4))       ; список — в начало, вектор — в конец
(println (assoc m :c 3) (dissoc m :a))
(println (get m :a) (:a m) (m :b))          ; ключ как функция
(println (conj s 2) (contains? s 5))
(println (count vec1) (nth vec1 1) (keys m) (vals m))
(println (into [] (map inc) vec1) (map inc vec1))
(println "исходные коллекции не изменились:" vec1 m)
