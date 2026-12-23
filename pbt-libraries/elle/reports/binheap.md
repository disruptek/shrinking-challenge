# Report for Elle std/check on "Binary Heap"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/binheap.md).

## Normalization

std/check produced 5 distinct counterexamples across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 61% | `[0 nil [0 [0 nil nil] [1 nil nil]]]` |
| 22% | `[0 nil [0 nil [0 [0 nil nil] [1 nil nil]]]]` |
| 14% | `[0 nil [0 nil [0 nil [0 [0 nil nil] [1 nil nil]]]]]` |
| 2% | `[0 [0 nil [0 [1 nil nil] nil]] [0 nil nil]]` |
| 1% | `[0 [0 [1 nil nil] nil] [0 nil nil]]` |

61% of the runs reached the smallest counterexample, `[0 nil [0 [0 nil nil] [1 nil nil]]]`.

See [every run](/pbt-libraries/elle/reports/binheap.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 193 | 794 | 282.5 | 305.0 | 286.9–323.1 |
| Shrinking time (ms) | 43.55 | 282.57 | 78.61 | 89.59 | 82.90–96.29 |
| Cases to failure | 2 | 11 | 3.5 | 4.2 | 3.7–4.6 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp binheap`
