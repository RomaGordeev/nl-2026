;; 02. Замыкания
(defn adder [n] (fn [x] (+ x n)))
(println ((adder 5) 10))

(defn make-counter []
  (let [c (atom 0)]
    (fn [] (swap! c inc))))
(def counter (make-counter))
(println [(counter) (counter) (counter)])
(def other (make-counter))                       ; у каждого счётчика своё состояние
(println "другой счётчик:" (other))
