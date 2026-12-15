(ns shop.util)

(defn format-price [x]
  (str (Math/round (double x)) " руб."))
