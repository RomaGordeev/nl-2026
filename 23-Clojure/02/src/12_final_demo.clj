;; 12. Итоговое демо: заказы, spec, ошибки как данные, transducer
(require '[clojure.spec.alpha :as s])
(s/def ::id int?)
(s/def ::qty (s/and int? pos?))
(s/def ::price (s/and number? pos?))
(s/def ::order (s/keys :req-un [::id ::qty ::price]))

(def orders [{:id 1 :qty 2 :price 50}
             {:id 2 :qty 0 :price 10}
             {:id 3 :qty 5 :price 20}
             {:id 4 :qty 1}])

(defn validate [o]
  (if (s/valid? ::order o) o (throw (ex-info "Неверный заказ" {:order o}))))

(defn safe-validate [o]
  (try {:ok (validate o)}
       (catch clojure.lang.ExceptionInfo e {:error (ex-data e)})))

(def results (map safe-validate orders))
(def good (keep :ok results))
(println "Верных:" (count good))
(println "Ошибки:" (map #(-> % :error :order :id) (filter :error results)))
(println "Сумма:" (transduce (map #(* (:qty %) (:price %))) + 0 good))
