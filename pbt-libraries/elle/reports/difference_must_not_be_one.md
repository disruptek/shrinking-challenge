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
| Evaluations | 94 | 171 | 106.0 | 110.6 | 107.6–113.5 |
| Shrinking time (ms) | 6.88 | 18.31 | 8.12 | 8.51 | 8.21–8.80 |
| Cases to failure | 7 | 15092 | 2318.0 | 3445.1 | 2767.9–4122.3 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp difference_must_not_be_one`
