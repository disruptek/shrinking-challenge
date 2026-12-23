(elle/epoch 22)
; The statistics of a report, its text, and the JSON it is made from.
; pbt-libraries/elle/README.md

(def stats ((import "../support/stats")))
(def report ((import "../support/report") stats))

(defn near? [a b]
  "Whether A and B differ by less than a thousandth."
  (< (abs (- a b)) 0.001))

; ── statistics ────────────────────────────────────────────────────────
; The deviation of 1 2 3 4 with n - 1 is 1.29099, so the half width of the
; interval is 1.96 * 1.29099 / 2 = 1.26517.
(let [s (stats:summary [4 1 3 2])]
  (assert (= [1 4 2.5 2.5] [(s :min) (s :max) (s :median) (s :mean)]))
  (assert (near? 1.23483 (s :low)))
  (assert (near? 3.76517 (s :high))))
(let [s (stats:summary [7 1 4])]
  (assert (= [4.0 4.0] [(s :median) (s :mean)]) "the middle of an odd count"))
(let [s (stats:summary [9])]
  (assert (= [9.0 9.0 9.0] [(s :mean) (s :low) (s :high)])
          "one value has no spread"))
(assert (= [["b" 3] ["a" 1] ["c" 1]] (stats:tally ["b" "c" "b" "a" "b"]))
        "the most common first, then in order of the text")

; ── the text ──────────────────────────────────────────────────────────
(defn record [shrunk minimal]
  "A record that ended on the text SHRUNK."
  {:seed 1
   :original "[9 8]"
   :shrunk shrunk
   :evaluations 10
   :cases 3
   :milliseconds 1.5
   :minimal minimal})

(def c {:name "toy" :title "Toy" :spec "reverse" :smallest [0 1]})
(def four
  [(record "[0 1]" true) (record "[0 1]" true) (record "[0 2]" true)
   (record "[0 1]" false)])
(def text (report:markdown c four "elle run.lisp toy"))

(defn has [part]
  "Assert that the report holds PART."
  (assert (string/contains? text part) (string "the report holds: " part)))

(assert (string/starts-with? text "# Report for Elle std/check on \"Toy\"\n"))
(has "2 distinct counterexamples across 4 failing runs")
(has "| 75% | `[0 1]` |")
(has "| 25% | `[0 2]` |")
(has "75% of the runs reached the smallest counterexample, `[0 1]`")
(has "The limit of candidates stopped the shrinker in 1 of 4 runs.")
(has "| Evaluations | 10 | 10 | 10.0 | 10.0 | 10.0–10.0 |")
(has "(/challenges/reverse.md)")
(has "elle run.lisp toy")
(has (elle/version))

(def whole (report:markdown c [(record "[0 1]" true)] "x"))
(assert (not (string/contains? whole "The limit of candidates"))
        "the limit stopped no run")
(assert (string/contains? whole "1 distinct counterexample across 1 failing run"))

; Many distinct results take ten rows, and a count of the rest. A long value
; loses its middle, and keeps the end that tells it from the next. The JSON
; holds it whole.
(def many
  (->array (map (fn [i] (record (string "[" i "]") true)) (range 100 113))))
(def many-text (report:markdown c many "x"))
(def rows
  (filter (fn [l] (string/starts-with? l "| 7.7% |"))
          (string/split many-text "\n")))
(assert (= 10 (length rows)))
(assert (string/contains? many-text "3 more"))
(def long-value (string "[1" (string/repeat " 0" 250) " 900]"))
(def cut (report:markdown c [(record long-value true)] "x"))
(assert (string/contains? cut "`[1 0 0") "a long value keeps its start")
(assert (string/contains? cut "0 900]`") "and its end")
(assert (string/contains? cut "…"))
(assert (not (string/contains? cut (string/repeat " 0" 100))))

; ── JSON ──────────────────────────────────────────────────────────────
; The other libraries nest each value under the name of its parameter.
(let [first-record (get (json/parse (report:json four)) 0)]
  (assert (= {"p" "[9 8]"} (get first-record "original")))
  (assert (= {"p" "[0 1]"} (get first-record "shrunk")))
  (assert (= 10 (get first-record "evaluations"))))
(assert (= four (report:parse (report:json four))) "the records come back")

; ── the summary ───────────────────────────────────────────────────────
(def row
  "| [Toy](/pbt-libraries/elle/reports/toy.md) | 75% | 2 | 10.0 | 1.50 | 3.0 | 1 |")
(assert (string/contains? (report:summary [[c four]]) row))

(println "report: all tests passed")
