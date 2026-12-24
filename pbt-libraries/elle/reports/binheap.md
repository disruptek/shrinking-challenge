# Report for Elle std/check on "Binary Heap"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/binheap.md).

## Normalization

std/check produced 4 distinct counterexamples across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 93% | `[0 nil [0 [0 nil nil] [1 nil nil]]]` |
| 5% | `[0 [0 [1 nil nil] nil] [0 nil nil]]` |
| 1% | `[0 [0 [1211873 nil nil] nil] [1138432 nil nil]]` |
| 1% | `[0 [0 [741493 nil nil] nil] [0 nil nil]]` |

93% of the runs reached the smallest counterexample, `[0 nil [0 [0 nil nil] [1 nil nil]]]`.
The limit of candidates stopped the shrinker in 2 of 100 runs.

See [every run](/pbt-libraries/elle/reports/binheap.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 184 | 1001 | 349.5 | 379.2 | 351.5–406.9 |
| Shrinking time (ms) | 41.11 | 347.49 | 89.92 | 107.93 | 97.14–118.73 |
| Cases to failure | 2 | 18 | 4.0 | 4.8 | 4.1–5.5 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp binheap`
