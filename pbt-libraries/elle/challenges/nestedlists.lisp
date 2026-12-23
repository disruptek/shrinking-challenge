(elle/epoch 22)
;; An array of arrays that holds more than ten elements.
;; challenges/nestedlists.md

(fn [check challenge values]
  [(challenge "nestedlists" "Nested Lists" :spec "nestedlists"
              :generator (check:array-of (check:array-of values:int32 20) 20)
              :property (fn [xss] (<= (length (values:flat xss)) 10))
              :smallest [[0 0 0 0 0 0 0 0 0 0 0]])])
