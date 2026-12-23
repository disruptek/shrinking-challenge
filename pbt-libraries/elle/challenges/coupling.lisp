(elle/epoch 22)
;; An array whose elements are indexes of it, and two indexes that each hold the other.
;; challenges/coupling.md

(fn [check challenge values]
  (defn no-two-cycle? [xs]
    "Whether no two indexes of XS each hold the other. Skip the case unless
     each element is an index of XS."
    (check:assume (all? (fn [v] (< v (length xs))) xs))
    (all? (fn [i]
            (let [j (get xs i)]
              (or (= i j) (not (= i (get xs j)))))) (range (length xs))))

  [(challenge "coupling" "Coupling" :spec "coupling"
              :generator (check:array-of (check:int 0 10) 100)
              :property no-two-cycle? :smallest [1 0])])
