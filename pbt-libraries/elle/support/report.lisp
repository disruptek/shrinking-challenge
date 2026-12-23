(elle/epoch 22)
;; The text of a report and of the summary, and the JSON of the records behind them.
;; pbt-libraries/elle/README.md

(fn [stats]
  (def reports "/pbt-libraries/elle/reports/")
  (def most-rows 10)
  (def kept-characters 50)

  ; ── numbers and names ─────────────────────────────────────────────────
  (defn percent [n of]
    "N of OF as a percentage, with one decimal unless that is 0."
    (let [text (string/format "{:.1f}" (/ (* 100.0 n) of))]
      (string (if (string/ends-with? text ".0")
                (slice text 0 (- (length text) 2))
                text) "%")))

  (defn plural [n noun]
    "N and NOUN, with an s unless N is 1."
    (string n " " noun (if (= n 1) "" "s")))

  (defn code [text]
    "TEXT as Markdown code. A long text keeps kept-characters at each end."
    (let [n (length text)]
      (if (> n (* 2 kept-characters))
        (string "`" (slice text 0 kept-characters) " … "
                (slice text (- n kept-characters)) "`")
        (string "`" text "`"))))

  (defn column [records k]
    "The field K of each record."
    (->array (map (fn [r] (get r k)) records)))

  (defn count-if [pred xs]
    "How many of XS satisfy PRED."
    (length (filter pred xs)))

  (defn reached [c records]
    "How many of RECORDS ended on the smallest counterexample of C."
    (let [smallest (string (c :smallest))]
      (count-if (fn [r] (= smallest (r :shrunk))) records)))

  (defn stopped [records]
    "How many of RECORDS the limit of candidates stopped."
    (count-if (fn [r] (not (r :minimal))) records))

  ; ── one report ────────────────────────────────────────────────────────
  (defn metric [label ends middle xs]
    "The table row of the numbers XS. ENDS formats the least and the most, and
     MIDDLE the rest."
    (let [s (stats:summary xs)
          end (fn [k] (string/format ends (get s k)))
          mid (fn [k] (string/format middle (get s k)))]
      (string "| " label " | " (end :min) " | " (end :max) " | " (mid :median)
              " | " (mid :mean) " | " (mid :low) "–" (mid :high) " |")))

  (defn markdown [c records command]
    "The report of RECORDS, the measured runs of the challenge C. COMMAND
     repeats them."
    (let [n (length records)
          tally (stats:tally (column records :shrunk))
          distinct-count (length tally)
          cut (stopped records)
          rows (map (fn [[text k]]
                      (string "| " (percent k n) " | " (code text) " |"))
                    (take most-rows tally))
          rest-count (- distinct-count most-rows)]
      (string/join [(string "# Report for Elle std/check on \"" (c :title) "\"")
                    ""
                    (string "This report was generated with Elle "
                            (elle/version)
                            ". It covers [this challenge](/challenges/"
                            (c :spec) ".md).") "" "## Normalization" ""
                    (string "std/check produced "
                            (plural distinct-count "distinct counterexample")
                            " across " (plural n "failing run") ":") ""
                    "| Prevalence | Counterexample |" "|---|---|" ...rows ""
                    ...(if (> rest-count 0)
                         [(string "And " rest-count " more.") ""]
                         [])
                    (string (percent (reached c records) n)
                            " of the runs reached the smallest counterexample, "
                            (code (string (c :smallest))) ".")
                    ...(if (> cut 0)
                         [(string "The limit of candidates stopped the shrinker in "
                                  cut " of " (plural n "run") ".")]
                         []) ""
                    (string "See [every run](" reports (c :name)
                            ".json), with its first failing value.") ""
                    "## Performance" ""
                    "| Metric | Min | Max | Median | Mean | 95% CI |"
                    "|---|---|---|---|---|---|"
                    (metric "Evaluations" "{}" "{:.1f}"
                            (column records :evaluations))
                    (metric "Shrinking time (ms)" "{:.2f}" "{:.2f}"
                            (column records :milliseconds))
                    (metric "Cases to failure" "{}" "{:.1f}"
                            (column records :cases)) ""
                    "[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts."
                    "" "## Reproduction" "" "From `pbt-libraries/elle`, run:" ""
                    (string "`" command "`") ""] "\n")))

  ; ── JSON ──────────────────────────────────────────────────────────────
  (def plain-fields [:seed :evaluations :cases :milliseconds :minimal])
  (def value-fields [:original :shrunk])

  (defn json [records]
    "RECORDS as JSON. Each value sits under the name of its parameter, p, as
     in the files of the other libraries."
    (string (json/pretty (map (fn [r]
                                (from-pairs
                                  [...(map (fn [k] [(string k) (get r k)])
                                        plain-fields)
                                   ...(map (fn [k] [(string k) {"p" (get r k)}])
                                        value-fields)])) records)) "\n"))

  (defn parse [text]
    "The records that `json` wrote as TEXT."
    (->array (map (fn [r]
                    (from-pairs [...(map (fn [k] [k (get r k)]) plain-fields)
                                 ...(map (fn [k] [k (get (get r k) :p)])
                                      value-fields)]))
                  (json/parse text :keys :keyword))))

  ; ── the summary ───────────────────────────────────────────────────────
  (defn mean-of [records k]
    "The mean of the field K over RECORDS."
    (get (stats:summary (column records k)) :mean))

  (defn summary-row [[c records]]
    "The row of the challenge C in the summary."
    (string "| [" (c :title) "](" reports (c :name) ".md) | "
            (percent (reached c records) (length records)) " | "
            (length (stats:tally (column records :shrunk))) " | "
            (string/format "{:.1f}" (mean-of records :evaluations)) " | "
            (string/format "{:.2f}" (mean-of records :milliseconds)) " | "
            (string/format "{:.1f}" (mean-of records :cases)) " | "
            (stopped records) " |"))

  (defn summary [measured]
    "The summary of MEASURED, an array of [challenge records]."
    (string/join ["# Summary for Elle std/check" ""
                  "Each number but the counts is a mean over the failing runs of a report."
                  ""
                  (string "| Challenge | Smallest reached | Distinct results | Evaluations "
                          "| Shrinking time (ms) | Cases to failure | Stopped by the limit |")
                  "|---|---|---|---|---|---|---|" ...(map summary-row measured)
                  ""] "\n"))

  {:markdown markdown :json json :parse parse :summary summary})
