;; 01. future, promise, delay, pmap
(def f (future (Thread/sleep 100) 42))
(println @f)
(println (let [p (promise)] (deliver p 1) @p))
(def d (delay (println "calc") 42))
(println @d)
(println @d)                      ; второй раз «calc» не печатается
(println (pmap #(* % %) [1 2 3]))

(shutdown-agents)
