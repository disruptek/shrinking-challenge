(elle/epoch 22)
;; The constructor of a challenge.
;; pbt-libraries/elle/README.md

(fn []
  (defn challenge [name title &named spec generator property smallest]
    "A challenge: PROPERTY, which some value of GENERATOR breaks. NAME names
     its report and TITLE heads it. SPEC names the text under challenges/.
     SMALLEST is the simplest counterexample in the order of std/check."
    {:name name
     :title title
     :spec spec
     :generator generator
     :property property
     :smallest smallest})

  {:challenge challenge})
