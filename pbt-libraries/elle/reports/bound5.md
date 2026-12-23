# Report for Elle std/check on "Bound 5"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/bound5.md).

## Normalization

std/check produced 2 distinct counterexamples across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 99% | `[[] [] [] [-1] [-32768]]` |
| 1% | `[[] [] [] [-16404] [-16428]]` |

99% of the runs reached the smallest counterexample, `[[] [] [] [-1] [-32768]]`.
The limit of candidates stopped the shrinker in 1 of 100 runs.

See [every run](/pbt-libraries/elle/reports/bound5.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 90 | 567 | 203.0 | 211.1 | 191.4–230.9 |
| Shrinking time (ms) | 16.43 | 105.87 | 33.84 | 40.30 | 36.15–44.46 |
| Cases to failure | 2 | 29 | 8.0 | 7.8 | 7.0–8.7 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp bound5`
