(elle/epoch 22)
;; An array and one of its elements, and a removal that takes out only the first of equal elements.
;; challenges/deletion.md

(fn [check challenge values]
  (def with-element
    (check:bind (check:array-of values:int32 100 :min 1)
                (fn [xs] (check:tuple (check:constant xs) (check:element xs)))
                :from first))

  (defn without-first [xs x]
    "XS without the first element equal to X."
    (let [i (find-index (fn [y] (= x y)) xs)]
      (if (nil? i)
        xs
        (concat (slice xs 0 i) (slice xs (+ i 1))))))

  (defn removed? [[xs x]]
    "Whether `without-first` leaves no X in XS."
    (all? (fn [y] (not (= x y))) (without-first xs x)))

  [(challenge "deletion" "Deletion" :spec "deletion" :generator with-element
              :property removed? :smallest [[0 0] 0])])
