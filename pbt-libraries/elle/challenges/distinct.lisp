(elle/epoch 22)
;; An array of integers that holds three distinct ones.
;; challenges/distinct.md

(fn [check challenge values]
  [(challenge "distinct" "Distinct" :spec "distinct"
              :generator (check:array-of values:int32 100)
              :property (fn [xs] (< (length (apply set xs)) 3))
              :smallest [0 1 -1])])
