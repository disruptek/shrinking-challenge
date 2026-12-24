# Report for Elle std/check on "Difference Must Not Be One"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/difference.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[10 9]` |

100% of the runs reached the smallest counterexample, `[10 9]`.

See [every run](/pbt-libraries/elle/reports/difference_must_not_be_one.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 71 | 158 | 124.0 | 126.5 | 123.1–129.8 |
| Shrinking time (ms) | 6.58 | 42.24 | 12.89 | 15.64 | 14.34–16.95 |
| Cases to failure | 2 | 514 | 94.0 | 138.1 | 113.2–163.1 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp difference_must_not_be_one`
