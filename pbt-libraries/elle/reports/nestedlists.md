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
| Evaluations | 331 | 961 | 398.0 | 412.7 | 400.3–425.2 |
| Shrinking time (ms) | 33.43 | 176.08 | 41.58 | 46.91 | 42.95–50.86 |
| Cases to failure | 2 | 48 | 13.5 | 14.9 | 12.9–16.9 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp nestedlists`
