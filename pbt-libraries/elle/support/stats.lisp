(elle/epoch 22)
;; The statistics a report prints.
;; pbt-libraries/elle/README.md

(fn []
  (defn total [xs]
    "The sum of XS."
    (fold + 0 xs))

  (defn summary [xs]
    "The :min, :max, :median and :mean of the numbers XS, and as :low and
     :high the 95% confidence interval of the mean, by the normal
     approximation."
    (let [sorted (sort xs)
          n (length sorted)
          half (/ n 2)
          median (if (odd? n)
                   (float (get sorted half))
                   (/ (+ (get sorted (- half 1)) (get sorted half)) 2.0))
          mean (/ (float (total sorted)) n)
          squares (total (map (fn [x] (* (- x mean) (- x mean))) sorted))
          width (if (< n 2)
                  0.0
                  (* 1.96 (math/sqrt (/ squares (* (- n 1.0) n)))))]
      {:min (get sorted 0)
       :max (get sorted (- n 1))
       :median median
       :mean mean
       :low (- mean width)
       :high (+ mean width)}))

  (defn tally [texts]
    "Each distinct text of TEXTS with its count, as [text count], the most
     common first and then in the order of the text."
    (let [counts @{}]
      (each t in texts
        (put counts t (+ 1 (or (get counts t) 0))))
      (->array (map (fn [[less t]] [t (- less)])
                    (sort (map (fn [[t n]] [(- n) t]) (->array (pairs counts))))))))

  {:summary summary :tally tally})
