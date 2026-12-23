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
| Evaluations | 119 | 174 | 165.0 | 160.8 | 158.2–163.4 |
| Shrinking time (ms) | 7.25 | 44.70 | 11.07 | 12.54 | 11.56–13.52 |
| Cases to failure | 2 | 19 | 6.5 | 6.8 | 6.2–7.5 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp distinct`
