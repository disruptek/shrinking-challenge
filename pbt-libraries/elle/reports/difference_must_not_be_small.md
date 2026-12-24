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
| Evaluations | 100 | 204 | 130.5 | 133.8 | 129.8–137.9 |
| Shrinking time (ms) | 10.42 | 62.48 | 15.59 | 18.20 | 16.52–19.88 |
| Cases to failure | 3 | 377 | 61.0 | 80.9 | 66.3–95.5 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp difference_must_not_be_small`
