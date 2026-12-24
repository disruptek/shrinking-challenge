(elle/epoch 22)
; The command: what it writes for one challenge, its list, its summary, and the arguments it refuses.
; pbt-libraries/elle/README.md

(def here (path/parent (get (meta/location) :file)))
(def script (path/join here "../run.lisp"))

(defn command [& args]
  "What `elle run.lisp ARGS` answers: its :exit, :stdout and :stderr. The elle
   is the one that runs this test."
  (subprocess/system (elle/executable) [script ...args]))

(with-temp-dir dir
  (let [r (command "--runs" "3" "--out" dir "reverse")]
    (assert (= 0 (r :exit)) (r :stderr))
    (assert (= 3
               (length (json/parse (file/read (path/join dir "reverse.json")))))
            "a record for each run")
    (assert (string/contains? (file/read (path/join dir "reverse.md"))
                              "elle run.lisp --runs 3 reverse")
            "the report names the command that repeats it")
    (assert (not (path/exists? (path/join dir "summary.md")))
            "one challenge writes no summary"))
  (let [r (command "--summary" "--out" dir)]
    (assert (not (= 0 (r :exit))) "a summary needs the JSON of each challenge")
    (assert (string/contains? (r :stderr) "binheap")
            "and names the first one that is missing")))

(let [r (command "--list")
      names (string/split (string/trim (r :stdout)) "\n")]
  (assert (= 13 (length names)))
  (assert (contains? (apply set names) "difference_must_not_be_one")))

(each [args part] in [[["no-such-challenge"] "no-such-challenge"]
                      [["--runs" "0" "reverse"] "--runs"]
                      [["--runs" "x" "reverse"] "--runs"]]
  (let [r (command ...args)]
    (assert (not (= 0 (r :exit))) (string "refuses " args))
    (assert (string/contains? (r :stderr) part)
            (string "and the message names " part))))

(println "run: all tests passed")
