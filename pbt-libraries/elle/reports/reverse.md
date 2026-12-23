# Report for Elle std/check on "Reverse"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/reverse.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[0 1]` |

100% of the runs reached the smallest counterexample, `[0 1]`.

See [every run](/pbt-libraries/elle/reports/reverse.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 51 | 70 | 66.0 | 65.7 | 65.1–66.3 |
| Shrinking time (ms) | 3.65 | 16.79 | 5.01 | 6.47 | 5.91–7.03 |
| Cases to failure | 2 | 13 | 5.0 | 5.6 | 5.1–6.1 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp reverse`
