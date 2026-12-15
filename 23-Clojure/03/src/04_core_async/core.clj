;; 04. core.async: каналы и go-блоки
(require '[clojure.core.async :as a])

(let [c (a/chan 10)]
  (a/go (doseq [i (range 3)] (a/>! c i))
        (a/close! c))
  (println (a/<!! (a/into [] c))))

(shutdown-agents)
