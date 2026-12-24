# Report for Elle std/check on "Coupling"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/coupling.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[1 0]` |

100% of the runs reached the smallest counterexample, `[1 0]`.

See [every run](/pbt-libraries/elle/reports/coupling.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 13 | 297 | 90.5 | 105.4 | 88.7–122.1 |
| Shrinking time (ms) | 1.54 | 89.88 | 13.51 | 17.57 | 14.42–20.73 |
| Cases to failure | 2 | 26 | 11.0 | 11.8 | 10.6–13.1 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp coupling`
