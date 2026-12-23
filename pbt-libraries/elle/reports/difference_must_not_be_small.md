# Report for Elle std/check on "Difference Must Not Be Small"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/difference.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[10 6]` |

100% of the runs reached the smallest counterexample, `[10 6]`.

See [every run](/pbt-libraries/elle/reports/difference_must_not_be_small.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 45 | 258 | 144.0 | 145.0 | 137.6–152.4 |
| Shrinking time (ms) | 3.72 | 37.65 | 11.58 | 12.67 | 11.73–13.61 |
| Cases to failure | 13 | 5262 | 494.0 | 754.4 | 595.2–913.7 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp difference_must_not_be_small`
