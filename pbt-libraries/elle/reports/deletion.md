# Report for Elle std/check on "Deletion"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/deletion.md).

## Normalization

std/check produced 2 distinct counterexamples across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 99% | `[[0 0] 0]` |
| 1% | `[[761491294 982439414 1854138986 601033722 -179776 … 280600 -475266067 341269816 651195140] 2147483647]` |

99% of the runs reached the smallest counterexample, `[[0 0] 0]`.
The limit of candidates stopped the shrinker in 1 of 100 runs.

See [every run](/pbt-libraries/elle/reports/deletion.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 6 | 1001 | 18.0 | 43.2 | 20.8–65.7 |
| Shrinking time (ms) | 1.68 | 344.19 | 5.87 | 13.37 | 5.71–21.03 |
| Cases to failure | 2 | 41 | 10.0 | 11.7 | 10.1–13.2 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp deletion`
