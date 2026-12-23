(elle/epoch 22)
;; An array that differs from its reverse.
;; challenges/reverse.md

(fn [check challenge values]
  [(challenge "reverse" "Reverse" :spec "reverse"
              :generator (check:array-of values:int32 100)
              :property (fn [xs] (= xs (reverse xs))) :smallest [0 1])])
