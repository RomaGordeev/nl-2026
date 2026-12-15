;; 03. Ленивые последовательности
(println (take 5 (iterate #(* 2 %) 1)))
(def fibs (lazy-cat [0 1] (map + fibs (rest fibs))))
(println (take 10 fibs))

(def xs (map println [1 2 3]))     ; ничего не напечатано: map ленивый
(println (realized? xs))
(doall xs)                         ; doall заставляет вычислить всё
