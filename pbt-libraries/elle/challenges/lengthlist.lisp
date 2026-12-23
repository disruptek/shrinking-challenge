(elle/epoch 22)
;; An array whose length is drawn first and bound, and an element of 900 or more.
;; challenges/lengthlist.md

(fn [check challenge values]
  (def bound-length
    (check:bind (check:int 1 100)
                (fn [n] (check:array-of (check:int 0 1000) n :min n))
                :from length))

  [(challenge "lengthlist" "Length List" :spec "lengthlist"
              :generator bound-length
              :property (fn [xs] (all? (fn [x] (< x 900)) xs)) :smallest [900])])
