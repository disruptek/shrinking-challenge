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
| Evaluations | 89 | 806 | 221.5 | 254.4 | 224.3–284.6 |
| Shrinking time (ms) | 7.97 | 223.16 | 24.26 | 30.88 | 25.16–36.60 |
| Cases to failure | 2 | 44 | 6.0 | 9.3 | 7.7–11.0 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp calculator`
