;; 07. Ввод и вывод в консоль
(print "Введите имя: ") (flush)
(let [name (or (read-line) "друг")]
  (print "Введите возраст: ") (flush)
  (let [age (or (parse-long (or (read-line) "")) 0)]
    (println (str "Привет, " name "!"))
    (printf "В следующем году тебе будет %d.%n" (inc age))
    (prn {:name name :age age})))
