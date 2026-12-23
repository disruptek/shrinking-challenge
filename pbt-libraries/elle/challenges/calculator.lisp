(elle/epoch 22)
;; Expressions of integers, additions and divisions, and a divisor that is 0 without being the literal 0.
;; challenges/calculator.md
;;
;; An expression is an integer, [:+ a b] or [:/ a b].

(fn [check challenge values]
  (defn operations [part]
    "A generator of an addition or a division of two values of PART."
    (check:one-of [(check:tuple (check:constant :+) part part)
                   (check:tuple (check:constant :/) part part)]))

  (defn no-literal-zero? [e]
    "Whether no division in E has the literal 0 as its divisor."
    (or (int? e)
        (let [[op a b] e]
          (and (not (and (= op :/) (= b 0))) (no-literal-zero? a)
               (no-literal-zero? b)))))

  (defn evaluate [e]
    "The value of E. A division by zero raises."
    (if (int? e)
      e
      (let [[op a b] e]
        (if (= op :+)
          (+ (evaluate a) (evaluate b))
          (/ (evaluate a) (evaluate b))))))

  (defn evaluates? [e]
    "Whether E evaluates. Skip the case when E divides by the literal 0."
    (check:assume (no-literal-zero? e))
    (evaluate e)
    true)

  [(challenge "calculator" "Calculator" :spec "calculator"
              :generator (check:recursive values:int32 operations 5)
              :property evaluates? :smallest [:/ 0 [:+ 0 0]])])
