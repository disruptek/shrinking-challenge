(elle/epoch 22)
; Measures the challenges and writes their reports.
; pbt-libraries/elle/README.md

(def cli ((import "std/cli")))
(def check ((import "std/check")))
(def catalog ((import "./support/catalog") check))
(def measure ((import "./support/measure") check))
(def report ((import "./support/report") ((import "./support/stats"))))

(def default-runs 100)
(def default-shrinks 1000)

(def options
  {:name "elle run.lisp"
   :description "measure std/check on the shrinking challenges"
   :args [{:name "runs"
           :long "runs"
           :default (string default-runs)
           :help "failing runs to measure for each challenge"}
          {:name "shrinks"
           :long "shrinks"
           :default (string default-shrinks)
           :help "most candidates the shrinker runs"}
          {:name "out"
           :long "out"
           :default "reports"
           :help "directory of the reports"}
          {:name "list"
           :long "list"
           :action :flag
           :help "print the name of each challenge"}
          {:name "summary"
           :long "summary"
           :action :flag
           :help "write the summary alone, from earlier JSON"}
          {:name "challenges" :action :rest}]})

(defn refuse [message]
  "Raise a :usage-error that says MESSAGE."
  (error {:error :usage-error :message message}))

(defn count-option [args k]
  "The option K of ARGS as an integer of 1 or more."
  (let [text (get args k)
        [ok? n] (protect (parse-int text))]
    (unless (and ok? (int? n) (> n 0))
      (refuse (string "--" k ": expected an integer of 1 or more, got " text)))
    n))

(defn named [name]
  "The challenge called NAME."
  (or (find (fn [c] (= name (c :name))) catalog)
      (refuse (string "no challenge is called " name "; see --list"))))

(defn command-for [c runs shrinks]
  "The command that repeats the report of the challenge C."
  (string "elle run.lisp "
          (if (= runs default-runs) "" (string "--runs " runs " "))
          (if (= shrinks default-shrinks) "" (string "--shrinks " shrinks " "))
          (c :name)))

(defn write-report [c runs shrinks out]
  "Measure the challenge C, and write its JSON and its report to OUT."
  (let [records (measure:records c runs shrinks)
        path (fn [extension] (path/join out (string (c :name) extension)))]
    (file/write (path ".json") (report:json records))
    (file/write (path ".md")
                (report:markdown c records (command-for c runs shrinks)))
    (println (c :name) ": " (length records) " runs")))

(defn earlier-records [c out]
  "The records of the challenge C that an earlier run wrote to OUT."
  (let [path (path/join out (string (c :name) ".json"))]
    (unless (path/exists? path)
      (refuse (string "--summary: no " path "; run " (c :name) " first")))
    (report:parse (file/read path))))

(defn write-summary [out]
  "Write the summary of every challenge to OUT."
  (file/write (path/join out "summary.md")
              (report:summary (->array (map (fn [c] [c (earlier-records c out)])
                                         catalog)))))

(defn main [args]
  "Do what ARGS, the parsed command line, asks for."
  (let [runs (count-option args :runs)
        shrinks (count-option args :shrinks)
        out (args :out)
        names (args :challenges)
        chosen (if (empty? names) catalog (->array (map named names)))]
    (cond
      (args :list)
        (each c in catalog
          (println (c :name)))
      (args :summary) (write-summary out)
      true
        (begin
          (file/mkdir-all out)
          (each c in chosen
            (write-report c runs shrinks out))
          (when (empty? names) (write-summary out))))))

; The parser skips the first argument, which is the program's name in C.
(let [[ok? args] (protect (cli:parse options ["run.lisp" ...(sys/args)]))]
  (cond
    ok? (main args)
    (= :help-requested (get args :reason)) (println (args :message))
    true (error args)))
