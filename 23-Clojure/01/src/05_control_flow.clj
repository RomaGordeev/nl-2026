;; 05. Условия, циклы, итераторы, блоки
(def x 5)
(println (if (pos? x) "плюс" "не плюс"))           ; if — выражение
(println (cond (< x 0) "минус" (zero? x) "ноль" :else "плюс"))
(println (case 404 200 "OK" 404 "Not Found" "Unknown"))
(when (pos? x)
  (println "when: x > 0"))
(do (println "блок do") (println "из двух действий"))

(doseq [i [1 2 3]] (println "doseq" i))
(dotimes [i 3] (println "dotimes" i))
(println (for [i (range 5) :when (odd? i)] (* i i)))   ; (1 9)

(println (loop [i 0 acc []]
           (if (< i 3) (recur (inc i) (conj acc i)) acc)))

;; итераторы: seq-интерфейс
(println (first [10 20 30]) (rest [10 20 30]) (seq []))
(let [it (.iterator [1 2 3])]            ; Java-итератор через интероп
  (while (.hasNext it) (println "next =" (.next it))))
