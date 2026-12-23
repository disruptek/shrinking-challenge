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
| Evaluations | 336 | 800 | 457.0 | 453.6 | 440.6–466.6 |
| Shrinking time (ms) | 25.33 | 171.22 | 35.24 | 40.24 | 36.65–43.84 |
| Cases to failure | 2 | 34 | 11.0 | 12.2 | 10.8–13.6 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp large_union_list`
