;; 09. JVM и интероп с Java
(defn square [x] (* x x))
(println (class square))                         ; каждая функция — класс
(println (instance? Runnable square))

(println (.toUpperCase "abc"))
(println (Math/abs -5))
(import 'java.util.ArrayList)
(println (.size (doto (ArrayList.) (.add 1) (.add 2))))

(set! *warn-on-reflection* true)
(defn len [^String s] (.length s))               ; подсказка типа
(println (len "привет"))
