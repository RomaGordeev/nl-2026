;; 06. Мультиметоды и иерархии
(defmulti describe :type)
(defmethod describe :dog [_] "Гав")
(defmethod describe :cat [_] "Мяу")
(defmethod describe :default [_] "???")
(println (describe {:type :dog}) (describe {:type :fish}))

(derive ::dog ::animal)
(println (isa? ::dog ::animal))
