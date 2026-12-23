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
| Evaluations | 299 | 763 | 420.0 | 416.6 | 403.6–429.6 |
| Shrinking time (ms) | 23.58 | 171.48 | 34.37 | 39.75 | 36.07–43.42 |
| Cases to failure | 2 | 34 | 11.0 | 12.2 | 10.8–13.6 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp large_union_list`
