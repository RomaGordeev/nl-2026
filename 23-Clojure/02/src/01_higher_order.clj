;; 01. Функции высшего порядка
(println (map inc [1 2 3]))
(println (filter even? (range 10)))
(println (reduce + 0 [1 2 3]))
(println ((comp str inc) 5))
(println ((partial + 10) 5))
(println ((juxt min max) 3 1 2))
(println (->> (range 1 11) (filter odd?) (map #(* % %)) (reduce +)))
