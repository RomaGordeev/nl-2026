;; 05. Протоколы и records
(defprotocol Shape (area [s]))

(defrecord Circle [r] Shape
  (area [_] (* Math/PI r r)))
(defrecord Rect [w h] Shape
  (area [_] (* w h)))

(println (area (->Circle 2)))
(println (area (->Rect 3 4)))

;; протокол можно добавить к существующему типу, например к карте
(extend-protocol Shape
  clojure.lang.IPersistentMap
  (area [m] (* (:w m) (:h m))))
(println (area {:w 2 :h 5}))
