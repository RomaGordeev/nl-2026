;; 09. Деструктуризация
(let [{:keys [name age]} {:name "Аня" :age 20}]
  (println (str name ", " age)))
(let [[a b & more] [1 2 3 4]]
  (println [a b more]))
(defn show [{:keys [name]}] (str "Привет, " name))
(println (show {:name "Аня"}))
