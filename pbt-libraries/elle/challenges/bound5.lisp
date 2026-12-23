(elle/epoch 22)
;; Five arrays of 16-bit integers that each sum to less than 256, and a sum of all five that overflows.
;; challenges/bound5.md

(fn [check challenge values]
  (defn sum16 [xs]
    "The sum of XS in 16-bit two's complement."
    (- (mod (+ (fold + 0 xs) 32768) 65536) 32768))

  (def bounded
    (check:filter (fn [xs] (< (sum16 xs) 256))
                  (check:array-of (check:int -32768 32767) 10)))

  (defn sum-bounded? [xss]
    "Whether the sum of the arrays XSS is less than 5 * 256."
    (< (sum16 (values:flat xss)) 1280))

  [(challenge "bound5" "Bound 5" :spec "bound5"
              :generator (check:tuple bounded bounded bounded bounded bounded)
              :property sum-bounded? :smallest [[] [] [] [-1] [-32768]])])
