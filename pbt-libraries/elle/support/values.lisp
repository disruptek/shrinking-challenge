(elle/epoch 22)
;; What several challenges share: a wide integer, and the elements of nested arrays.
;; pbt-libraries/elle/README.md

(fn [check]
  (defn flat [xss]
    "The elements of each array of XSS, in order."
    (fold concat [] xss))

  {:int32 (check:int -2147483648 2147483647) :flat flat})
