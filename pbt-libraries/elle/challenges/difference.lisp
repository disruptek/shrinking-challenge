(elle/epoch 22)
;; Two positive integers whose difference must not be zero, small or one, unless the first is below 10.
;; challenges/difference.md

(fn [check challenge values]
  (defn magnitude [n]
    "The index of the highest bit of N, for N of 1 or more."
    (if (< n 2)
      0
      (+ 1 (magnitude (bit/shr n 1)))))

  ; README.md says why the integer is drawn in two steps, and why the ranges
  ; overlap.
  (def positive
    (check:bind (check:int 0 30) (fn [w] (check:int 1 (- (bit/shl 2 w) 1)))
                :from (fn [n] (when (and (int? n) (> n 0)) (magnitude n)))))

  (defn difference [name title bad? smallest]
    "The challenge NAME, whose property is that the difference of a pair is
     not BAD?."
    (challenge name title :spec "difference"
               :generator (check:tuple positive positive)
               :property (fn [[a b]] (or (< a 10) (not (bad? (abs (- a b))))))
               :smallest smallest))

  [(difference "difference_must_not_be_zero" "Difference Must Not Be Zero"
               (fn [d] (= d 0)) [10 10])
   (difference "difference_must_not_be_small" "Difference Must Not Be Small"
               (fn [d] (<= 1 d 4)) [10 6])
   (difference "difference_must_not_be_one" "Difference Must Not Be One"
               (fn [d] (= d 1)) [10 9])])
