;; 07. Инструменты отладки в REPL
(require '[clojure.repl :refer [doc source]]
         '[clojure.pprint :refer [pprint]])
(doc inc)                                  ; справка по функции
(source when-not)                          ; исходный код
(pprint {:user {:name "Аня" :roles [:admin :dev]} :count 3})
(add-tap #(println "tap:" %))
(tap> {:x 1})                              ; отправить значение «наружу»
(Thread/sleep 200)
