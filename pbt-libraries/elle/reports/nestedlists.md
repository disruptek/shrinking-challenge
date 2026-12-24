# Report for Elle std/check on "Nested Lists"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/nestedlists.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[[0 0 0 0 0 0 0 0 0 0 0]]` |

100% of the runs reached the smallest counterexample, `[[0 0 0 0 0 0 0 0 0 0 0]]`.

See [every run](/pbt-libraries/elle/reports/nestedlists.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 253 | 469 | 318.5 | 320.8 | 314.9–326.6 |
| Shrinking time (ms) | 29.05 | 186.24 | 38.70 | 46.05 | 42.00–50.10 |
| Cases to failure | 2 | 40 | 11.5 | 13.0 | 11.3–14.6 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp nestedlists`
