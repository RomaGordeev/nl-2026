;; 04. Рекурсия: JVM не оптимизирует хвостовые вызовы
(defn count-down [n] (if (zero? n) :done (count-down (dec n))))
(println (count-down 100))
(println (try (count-down 1000000) (catch StackOverflowError _ :overflow)))

(defn count-down2 [n] (if (zero? n) :done (recur (dec n))))
(println (count-down2 1000000))

;; взаимная рекурсия через trampoline
(declare my-odd?)
(defn my-even? [n] (if (zero? n) true #(my-odd? (dec n))))
(defn my-odd?  [n] (if (zero? n) false #(my-even? (dec n))))
(println (trampoline my-even? 100000))
