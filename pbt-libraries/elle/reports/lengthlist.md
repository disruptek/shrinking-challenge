# Report for Elle std/check on "Length List"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/lengthlist.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[900]` |

100% of the runs reached the smallest counterexample, `[900]`.

See [every run](/pbt-libraries/elle/reports/lengthlist.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 20 | 526 | 164.5 | 151.6 | 134.4–168.7 |
| Shrinking time (ms) | 2.29 | 511.35 | 56.60 | 72.63 | 56.78–88.47 |
| Cases to failure | 2 | 6 | 2.0 | 2.4 | 2.2–2.5 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp lengthlist`
