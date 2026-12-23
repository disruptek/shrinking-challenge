(elle/epoch 22)
;; Every challenge, in the order of README.md.
;; pbt-libraries/elle/README.md
;;
;; Each file under challenges/ holds a function of std/check, the constructor
;; of a challenge and the shared values. It answers an array of challenges.

(fn [check]
  (def {:challenge challenge} ((import "./challenge")))
  (def values ((import "./values") check))

  (fold concat []
        (map (fn [make] (make check challenge values))
             [(import "../challenges/binheap") (import "../challenges/bound5")
              (import "../challenges/calculator")
              (import "../challenges/coupling")
              (import "../challenges/deletion")
              (import "../challenges/difference")
              (import "../challenges/distinct")
              (import "../challenges/large_union_list")
              (import "../challenges/lengthlist")
              (import "../challenges/nestedlists")
              (import "../challenges/reverse")])))
