(ns shop.core-test
  (:require [clojure.test :refer [deftest is]]
            [shop.core :as core]))

(deftest total-test
  (is (= "120 руб." (core/total 100))))
