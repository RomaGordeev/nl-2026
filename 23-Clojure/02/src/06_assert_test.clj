;; 06. assert, :pre/:post, clojure.test
(require '[clojure.test :refer [deftest is run-tests]])

(defn safe-sqrt [x] {:pre [(>= x 0)]} (Math/sqrt x))
(println (safe-sqrt 16.0))
(println (try (safe-sqrt -1.0) (catch AssertionError e (ex-message e))))

;; AssertionError — это Error, а не Exception
(println (try (assert (pos? -5) "x должен быть > 0")
              (catch Exception _ :exception)
              (catch AssertionError _ :assertion-error)))

(defn sum [& nums] (apply + nums))
(deftest sum-test
  (is (= 6 (sum 1 2 3)))
  (is (= 0 (sum))))
(run-tests)
