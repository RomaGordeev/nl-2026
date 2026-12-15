;; 02. Типы, операции, приведение типов
(println (map type [42 3.14 1/3 10N 1.5M "текст" \a :name 'sym true nil]))

(println "10 / 3 =" (/ 10 3))        ; дробь 10/3
(println "quot:" (quot 10 3) "mod:" (mod 10 3))
(println "(= 1 1.0):" (= 1 1.0) "(== 1 1.0):" (== 1 1.0))
(println "(= (int 1) 1):" (= (int 1) 1))   ; int и long с одним значением равны: одна числовая категория

;; приведение типов (parse-long — с версии 1.11)
(println (parse-long "42") (parse-long "abc"))   ; 42 nil
(println (double 3) (int 3.9) (str 42))
