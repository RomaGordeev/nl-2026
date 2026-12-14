;; 02. atom: атомарное изменение одного значения
(def counter (atom 0))
(let [fs (doall (for [_ (range 1000)]
                  (future (swap! counter inc))))]
  (run! deref fs))
(shutdown-agents)                 ; все future завершены, пул потоков больше не нужен: программа завершится сразу
(println @counter)                ; всегда 1000
(swap! counter + 10)
(println @counter)
(reset! counter 0)
(println @counter)
(println (compare-and-set! counter 0 5) @counter)
