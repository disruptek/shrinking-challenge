# Report for Elle std/check on "Bound 5"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/bound5.md).

## Normalization

std/check produced 3 distinct counterexamples across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 91% | `[[] [] [] [-1] [-32768]]` |
| 8% | `[[] [] [] [-1] [1 32767]]` |
| 1% | `[[] [] [] [-16404] [-16428]]` |

91% of the runs reached the smallest counterexample, `[[] [] [] [-1] [-32768]]`.
The limit of candidates stopped the shrinker in 1 of 100 runs.

See [every run](/pbt-libraries/elle/reports/bound5.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 81 | 564 | 194.0 | 198.8 | 180.4–217.2 |
| Shrinking time (ms) | 15.73 | 109.97 | 33.75 | 40.06 | 36.08–44.03 |
| Cases to failure | 2 | 29 | 8.0 | 7.8 | 7.0–8.7 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp bound5`
