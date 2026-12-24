# Report for Elle std/check on "Calculator"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/calculator.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[/ 0 [+ 0 0]]` |

100% of the runs reached the smallest counterexample, `[/ 0 [+ 0 0]]`.

See [every run](/pbt-libraries/elle/reports/calculator.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 59 | 458 | 139.5 | 164.9 | 144.7–185.0 |
| Shrinking time (ms) | 7.25 | 330.67 | 21.42 | 31.25 | 24.09–38.40 |
| Cases to failure | 2 | 41 | 7.0 | 10.0 | 8.3–11.7 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp calculator`
