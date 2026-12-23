# Report for Elle std/check on "Binary Heap"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/binheap.md).

## Normalization

std/check produced 3 distinct counterexamples across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 96% | `[0 nil [0 [0 nil nil] [1 nil nil]]]` |
| 3% | `[0 [0 [1 nil nil] nil] [0 nil nil]]` |
| 1% | `[0 nil [0 nil [0 [0 nil nil] [1 nil nil]]]]` |

96% of the runs reached the smallest counterexample, `[0 nil [0 [0 nil nil] [1 nil nil]]]`.
The limit of candidates stopped the shrinker in 2 of 100 runs.

See [every run](/pbt-libraries/elle/reports/binheap.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 260 | 1001 | 503.5 | 561.4 | 524.6–598.3 |
| Shrinking time (ms) | 52.46 | 339.44 | 120.81 | 141.29 | 129.65–152.92 |
| Cases to failure | 2 | 11 | 3.5 | 4.2 | 3.7–4.6 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp binheap`
