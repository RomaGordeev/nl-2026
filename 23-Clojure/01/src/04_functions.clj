;; 04. Функции: вход, выход, рекурсия
(defn square [x] (* x x))

(defn greet
  ([] (greet "мир"))                     ; несколько арностей
  ([name] (str "Привет, " name "!")))

(defn sum [& nums] (apply + nums))       ; & — остальные аргументы

(defn min-max [xs] [(apply min xs) (apply max xs)])   ; несколько значений

(defn fact-rec [n] (if (<= n 1) 1N (* n (fact-rec (dec n)))))

(defn fact [n]                           ; loop/recur не растит стек
  (loop [i n acc 1N]
    (if (<= i 1) acc (recur (dec i) (* acc i)))))

(println (square 5) (greet) (greet "Clojure") (sum 1 2 3 4))
(let [[lo hi] (min-max [3 1 2])] (println "min =" lo "max =" hi))
(println (map #(+ % 2) [1 2 3]))         ; анонимная функция
(println (fact-rec 20) (fact 20))
