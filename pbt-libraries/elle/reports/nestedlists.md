# Report for Elle std/check on "Nested Lists"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/nestedlists.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[[0 0 0 0 0 0 0 0 0 0 0]]` |

100% of the runs reached the smallest counterexample, `[[0 0 0 0 0 0 0 0 0 0 0]]`.
The limit of candidates stopped the shrinker in 1 of 100 runs.

See [every run](/pbt-libraries/elle/reports/nestedlists.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 430 | 1001 | 497.0 | 511.1 | 499.7–522.6 |
| Shrinking time (ms) | 39.45 | 189.82 | 46.10 | 53.58 | 49.58–57.58 |
| Cases to failure | 2 | 48 | 13.5 | 14.9 | 12.9–16.9 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp nestedlists`
