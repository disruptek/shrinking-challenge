(elle/epoch 22)
; Each challenge: its smallest counterexample fails and shrinks no further, a far one fails, and a value that should pass does.
; pbt-libraries/elle/README.md
;
; The values below are written from the challenge texts, not from what a run
; ended on. `check:reflect` turns each into the choices of a case, so a value
; the generator cannot make fails here as well.

(def check ((import "std/check")))
(def catalog ((import "../support/catalog") check))
(def here (path/parent (get (meta/location) :file)))

(def expected
  {"binheap" {:smallest [0 nil [0 [0 nil nil] [1 nil nil]]]
              :fails [[3 [4 [5 nil nil] [9 nil nil]] nil]]
              :passes [nil [0 nil nil] [1 [2 nil nil] [3 nil nil]]
                       [3 [4 [9 nil nil] [5 nil nil]] nil]]}
   "bound5" {:smallest [[] [] [] [-1] [-32768]]
             :fails [[[-20000] [-20000] [] [] []] [[1 32767] [] [-1] [] []]]
             :passes [[[] [] [] [] []] [[255] [255] [255] [255] [255]]
                      [[-32768] [] [] [] []]]}
   "calculator" {:smallest [:/ 0 [:+ 0 0]]
                 :fails [[:/ 1 [:+ 3 -3]] [:+ 7 [:/ 1 [:/ 1 2]]]]
                 :passes [5 [:/ 1 2] [:+ 1 [:/ 6 3]]]
                 :skips [[:/ 1 0] [:+ [:/ 0 0] [:/ 1 [:+ 1 -1]]]]}
   "coupling" {:smallest [1 0]
               :fails [[0 2 1] [3 1 2 0]]
               :passes [[] [0] [0 1 2] [1 2 0]]
               :skips [[1] [2 0]]}
   "deletion" {:smallest [[0 0] 0]
               :fails [[[5 7 5] 5] [[1 2 2 2] 2]]
               :passes [[[0] 0] [[5 7 5] 7]]}
   "difference_must_not_be_zero" {:smallest [10 10]
                                  :fails [[1000 1000]]
                                  :passes [[9 9] [10 11]]}
   "difference_must_not_be_small" {:smallest [10 6]
                                   :fails [[10 9] [1000 1004] [1000 999]]
                                   :passes [[9 8] [10 10] [10 5] [10 15]]}
   "difference_must_not_be_one" {:smallest [10 9]
                                 :fails [[10 11] [2000000 1999999]]
                                 :passes [[9 8] [10 10] [10 8]]}
   "distinct" {:smallest [0 1 -1]
               :fails [[5 5 6 7]]
               :passes [[] [1 1 1] [1 2 1 2]]}
   "large_union_list" {:smallest [[0 1 -1 2 -2]]
                       :fails [[[1] [2] [3] [4] [5]] [[1 2 3] [3 4 5]]]
                       :passes [[] [[1 2 3 4] [1 2 3 4]]]}
   "lengthlist" {:smallest [900]
                 :fails [[1000] [3 950 4]]
                 :passes [[0] [899 899]]}
   "nestedlists" {:smallest [[0 0 0 0 0 0 0 0 0 0 0]]
                  :fails [[[1 2 3 4 5 6] [1 2 3 4 5]]]
                  :passes [[] [[1 2 3 4 5] [1 2 3 4 5]]]}
   "reverse" {:smallest [0 1] :fails [[1 0] [1 2 3]] :passes [[] [4] [1 2 1]]}})

(def names (map (fn [c] (c :name)) catalog))
(assert (= (apply set names) (apply set (keys expected)))
        "the catalog holds each challenge, and no other")
(assert (= (length names) (length (keys expected))) "and holds it once")

(defn replay [c v shrinks]
  "The run of the case that makes V, with at most SHRINKS candidates."
  (let [choices (check:reflect (c :generator) v)]
    (assert choices (string (c :name) ": the generator makes " v))
    (check:run (c :generator) (c :property) :choices choices :shrinks shrinks)))

(each c in catalog
  (let [name (c :name)
        want (get expected name)]
    (assert (= (want :smallest) (c :smallest))
            (string name ": the smallest counterexample"))
    (assert (path/exists? (path/join here "../../../challenges"
                                     (string (c :spec) ".md")))
            (string name ": names the text of its challenge"))
    (let [r (replay c (want :smallest) 1000)]
      (assert (not (r :passed)) (string name ": the smallest value fails"))
      (assert (= [(want :smallest) true] [(r :value) (r :minimal)])
              (string name ": no step makes the smallest value simpler")))
    (each v in (want :fails)
      (let [r (replay c v 0)]
        (assert (= [false v] [(r :passed) (r :original)])
                (string name ": " v " fails"))))
    (each v in (want :passes)
      (let [r (replay c v 0)]
        (assert (= [true 1] [(r :passed) (r :cases)])
                (string name ": " v " passes"))))
    (each v in (or (get want :skips) [])
      (assert (= 1 (get (replay c v 0) :skipped)) (string name ": " v " skips")))))

(println "challenges: all tests passed")
