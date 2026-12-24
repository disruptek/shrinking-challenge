(elle/epoch 22)
; The measured runs: which seeds they keep, and what each record counts.
; pbt-libraries/elle/README.md
;
; Each property here logs its own calls, so a test counts the evaluations and
; the cases from the log and not from the code under test.

(def check ((import "std/check")))
(def challenge ((import "../support/challenge")))
(def measure ((import "../support/measure") check))

(defn logged [log outcome]
  "A property that logs what OUTCOME says of each value: :pass, :fail, :raise
   or :skip."
  (fn [v]
    (let [o (outcome v)]
      (push log o)
      (check:assume (not (= o :skip)))
      (when (= o :raise)
        (error {:error :bad-value :message (string v)}))
      (= o :pass))))

(defn toy [generator property]
  "A challenge of GENERATOR and PROPERTY."
  (challenge:challenge "toy" "Toy" :spec "toy" :generator generator
                       :property property :smallest 0))

(defn index-of [log o]
  "The index of the first O in LOG."
  (find-index (fn [x] (= x o)) log))

; ── a constant that fails has no candidate ────────────────────────────
(let [[r] (measure:records (toy (check:constant 5) (fn [_] false)) 1 1000)]
  (assert (= 1 (r :evaluations)) "the first failure, and not the last replay")
  (assert (= [1 1 "5" "5" true]
             [(r :seed) (r :cases) (r :original) (r :shrunk) (r :minimal)])))

; ── evaluations ───────────────────────────────────────────────────────
; A skip raises an error of its own once its case resumes. The count must not
; take it for the first failure. The first case is 0, which passes.
(each bad in [:fail :raise]
  (let [log @[]
        outcome (fn [n]
                  (cond
                    (odd? n) :skip
                    (< n 990) :pass
                    true bad))
        c (toy (check:int 0 1000) (logged log outcome))
        [r] (measure:records c 1 1000)
        first-bad (index-of log bad)]
    (assert (< (index-of log :skip) first-bad)
            "a case skips before the first failure")
    (assert (= (- (length log) first-bad 1) (r :evaluations))
            (string "from the first " bad " on, less the last replay"))
    (assert (= "990" (r :shrunk)))
    (assert (>= (r :milliseconds) 0.0))))

; ── seeds ─────────────────────────────────────────────────────────────
(def g (check:int 1 1000))
(defn rare [n]
  (not (= n 500)))
(defn rerun [seed]
  "The run of SEED, with the options README.md gives."
  (check:run g rare :depth 0 :pairs 0 :trials 100 :seed seed))

(let [rs (measure:records (toy g rare) 4 1000)
      seeds (range 1 (+ 1 (get (get rs 3) :seed)))
      reruns (map rerun seeds)
      failing (filter (fn [s] (not (get (rerun s) :passed))) seeds)]
  (assert (= (->array failing) (->array (map (fn [r] (r :seed)) rs)))
          "the first seeds whose runs fail, in order")
  (assert (> (length seeds) 4) "some seed passes")
  (each r in rs
    (assert (= (string (get (rerun (r :seed)) :original)) (r :original))
            "the seed repeats the run"))
  (assert (= (fold + 0 (map (fn [r] (r :cases)) reruns))
             (fold + 0 (map (fn [r] (r :cases)) rs)))
          "the cases of a passing seed count toward the next failure"))

; ── the start of a run ────────────────────────────────────────────────
; G draws once, so it has no pair of edges. Here each seed would fail on a pair
; first, and a test that asked only for a failure would pass.
(let [wide (check:int 0 1000000)
      two (check:tuple wide wide)
      apart (fn [[a b]] (< (+ a b) 900000))]
  (each r in (measure:records (toy two apart) 5 1000)
    (let [again (check:run two apart :depth 0 :pairs 0 :trials 100
                           :seed (r :seed))]
      (assert (= :random (again :origin)))
      (assert (= (string (again :original)) (r :original))
              "a run starts from a random case, not from a pair of edges"))))

; ── the limit ─────────────────────────────────────────────────────────
(let [c (toy (check:int 0 1000000) (fn [n] (< n 17)))
      [r] (measure:records c 1 2)]
  (assert (= [3 false] [(r :evaluations) (r :minimal)])
          "two candidates, then the limit stops the shrinker"))

; ── a run that fails in its generator is a defect of the challenge ────
(let [broken (toy (fn [draw] (error {:error :broken :message "x"}))
                  (fn [_] true))
      [ok? err] (protect (measure:records broken 1 1000))]
  (assert (= [false :generator-failed] [ok? (get err :error)])))

(println "measure: all tests passed")
