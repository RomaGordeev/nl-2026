(ns shop.core
  (:require [clojure.string :as str]
            [shop.util :refer [format-price]])
  (:import (java.time LocalDate)))

(defn- tax [price] (* price 0.2))          ; приватная функция

(defn total [price]
  (format-price (+ price (tax price))))

(defn -main [& _]
  (println (str/upper-case "итого:") (total 100))
  (println "Год:" (.getYear (LocalDate/of 2026 1 15))))
