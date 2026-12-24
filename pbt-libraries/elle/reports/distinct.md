# Report for Elle std/check on "Distinct"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/distinct.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[0 1 -1]` |

100% of the runs reached the smallest counterexample, `[0 1 -1]`.

See [every run](/pbt-libraries/elle/reports/distinct.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 75 | 153 | 123.0 | 122.2 | 118.0–126.3 |
| Shrinking time (ms) | 7.49 | 43.23 | 15.16 | 16.22 | 14.85–17.59 |
| Cases to failure | 2 | 15 | 7.0 | 7.6 | 6.9–8.3 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp distinct`
