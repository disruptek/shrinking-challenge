# Report for Elle std/check on "Deletion"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/deletion.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[[0 0] 0]` |

100% of the runs reached the smallest counterexample, `[[0 0] 0]`.

See [every run](/pbt-libraries/elle/reports/deletion.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 27 | 812 | 65.0 | 131.5 | 99.5–163.5 |
| Shrinking time (ms) | 3.42 | 163.83 | 9.03 | 21.69 | 15.20–28.19 |
| Cases to failure | 3 | 229 | 33.0 | 40.0 | 33.5–46.4 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp deletion`
