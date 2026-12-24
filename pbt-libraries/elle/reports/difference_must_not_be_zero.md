# Report for Elle std/check on "Difference Must Not Be Zero"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/difference.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[10 10]` |

100% of the runs reached the smallest counterexample, `[10 10]`.

See [every run](/pbt-libraries/elle/reports/difference_must_not_be_zero.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 75 | 156 | 129.5 | 130.5 | 127.5–133.5 |
| Shrinking time (ms) | 7.39 | 47.12 | 14.07 | 16.19 | 14.90–17.49 |
| Cases to failure | 2 | 375 | 47.0 | 69.7 | 55.9–83.4 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp difference_must_not_be_zero`
