;; 09. Итоговое демо: файл + коллекции + функции + консоль
(require '[clojure.java.io :as io])

(defn read-numbers [path]
  (with-open [r (io/reader path)]
    (doall (map parse-long (remove empty? (line-seq r))))))

(defn stats [xs]
  {:sum (reduce + xs)
   :avg (double (/ (reduce + xs) (count xs)))
   :max (apply max xs)})

(print "Ваше имя: ") (flush)
(let [name  (or (read-line) "друг")
      nums  (read-numbers "src/data/numbers.txt")
      st    (stats nums)
      text  (str "Привет, " name "! Числа: " (pr-str nums) "\n"
                 "Сумма: " (:sum st) ", среднее: " (:avg st) ", максимум: " (:max st) "\n")]
  (print text)
  (spit "src/data/result.txt" text)
  (println "Результат записан в src/data/result.txt"))
