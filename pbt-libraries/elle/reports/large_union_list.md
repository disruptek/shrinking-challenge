# Report for Elle std/check on "Large Union List"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/large_union_list.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[[0 1 -1 2 -2]]` |

100% of the runs reached the smallest counterexample, `[[0 1 -1 2 -2]]`.

See [every run](/pbt-libraries/elle/reports/large_union_list.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 253 | 410 | 343.0 | 337.2 | 331.5–343.0 |
| Shrinking time (ms) | 24.77 | 161.73 | 34.04 | 39.04 | 35.69–42.40 |
| Cases to failure | 2 | 36 | 10.0 | 11.8 | 10.4–13.3 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp large_union_list`
