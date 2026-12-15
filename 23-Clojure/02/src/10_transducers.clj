;; 10. Transducers
(def xf (comp (filter odd?) (map inc)))
(println (into [] xf (range 10)))
(println (transduce xf + 0 (range 10)))
(println (sequence xf [1 2 3]))
