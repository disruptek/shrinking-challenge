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
| Evaluations | 106 | 183 | 118.0 | 122.6 | 119.6–125.5 |
| Shrinking time (ms) | 8.00 | 31.39 | 9.06 | 9.71 | 9.17–10.26 |
| Cases to failure | 7 | 15092 | 2318.0 | 3445.1 | 2767.9–4122.3 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp difference_must_not_be_one`
