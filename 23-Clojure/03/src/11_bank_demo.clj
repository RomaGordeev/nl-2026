;; 11. Итоговое демо: протокол + records + ref/STM + future + макрос
(defprotocol Bank
  (balance [b i])
  (transfer! [b from to n])
  (total [b]))

(defrecord RefBank [accounts]
  Bank
  (balance [_ i] @(accounts i))
  (transfer! [_ from to n]
    (dosync (alter (accounts from) - n)
            (alter (accounts to) + n)))
  (total [_] (reduce + (map deref accounts))))

(defmacro with-log [label & body]
  `(do (println "старт:" ~label)
       (let [r# (do ~@body)]
         (println "готово:" ~label)
         r#)))

(def bank (->RefBank (vec (repeatedly 5 #(ref 1000)))))
(println "Всего до:" (total bank))
(with-log "100 переводов"
  (run! deref (doall (for [_ (range 100)]
                       (future (transfer! bank (rand-int 5) (rand-int 5) 10))))))
(println "Всего после:" (total bank))
(shutdown-agents)
