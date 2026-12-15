;; 08. Работа с файлами (запускать из папки 01)
(require '[clojure.java.io :as io])

(println "slurp:" (slurp "src/data/numbers.txt"))

(with-open [r (io/reader "src/data/numbers.txt")]   ; закроет файл сам
  (println "числа:" (doall (map parse-long (line-seq r)))))

(spit "src/data/result.txt" "Файл создан программой на Clojure\n")
(spit "src/data/result.txt" "вторая строка\n" :append true)
(println "записано:" (slurp "src/data/result.txt"))
