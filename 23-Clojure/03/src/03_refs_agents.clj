;; 03. ref + dosync (STM) и agent
(def a (ref 100))
(def b (ref 0))
(dosync
  (alter a - 30)
  (alter b + 30))
(println [@a @b])

(def log (agent []))
(send log conj "event")
(await log)
(println @log)
(shutdown-agents)
