(elle/epoch 22)
;; An array of arrays that holds five distinct integers.
;; challenges/large_union_list.md

(fn [check challenge values]
  [(challenge "large_union_list" "Large Union List" :spec "large_union_list"
              :generator (check:array-of (check:array-of values:int32 20) 20)
              :property (fn [xss] (< (length (apply set (values:flat xss))) 5))
              :smallest [[0 1 -1 2 -2]])])
