(elle/epoch 22)
;; The measured runs of a challenge: one record for each of the first seeds whose run fails.
;; pbt-libraries/elle/README.md

(fn [check]
  (def trials 100)

  (defn skip? [err]
    "Whether ERR is the error check:assume raises to skip a case."
    (and (struct? err) (= :check/skip (get err :error))))

  (defn run-seed [c seed limit]
    "The run of the challenge C from SEED, with at most LIMIT candidates, as
     [result evaluations milliseconds]. The last two are nil when no case
     fails."
    (var evaluations 0)
    (var began nil)
    (defn watched [v]
      "The property of C, with each call from the first failure on counted."
      (when began (assign evaluations (+ evaluations 1)))
      (let [[returned? answer] (protect ((c :property) v))]
        (when (and (nil? began) (not (and returned? answer))
                   (not (and (not returned?) (skip? answer))))
          (assign began (clock/monotonic))
          (assign evaluations 1))
        (if returned? answer (error answer))))
    (let [r (check:run (c :generator) watched :depth 0 :pairs 0 :trials trials
                       :seed seed :shrinks limit)
          ended (clock/monotonic)]
      (when (= :generator (get r :failed-in))
        (error {:error :generator-failed
                :message (string (c :name) ": the generator raised " (r :error))}))
      ; The last call is the replay that looks for a flaky property.
      (if began
        [r (- evaluations 1) (* 1000.0 (- ended began))]
        [r nil nil])))

  (defn records [c runs limit]
    "A record for each of the first RUNS seeds, from 1 on, whose run of the
     challenge C fails. README.md lists the fields."
    (let [out @[]
          @seed 1
          @cases 0]
      (while (< (length out) runs)
        (let [[r evaluations milliseconds] (run-seed c seed limit)]
          (assign cases (+ cases (r :cases)))
          (when evaluations
            (push out
                  {:seed seed
                   :original (string (r :original))
                   :shrunk (string (r :value))
                   :evaluations evaluations
                   :cases cases
                   :milliseconds milliseconds
                   :minimal (r :minimal)})
            (assign cases 0))
          (assign seed (+ seed 1))))
      (freeze out)))

  {:records records})
