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
| Evaluations | 29 | 387 | 209.0 | 203.3 | 181.5–225.1 |
| Shrinking time (ms) | 2.65 | 388.73 | 58.33 | 80.21 | 65.13–95.29 |
| Cases to failure | 2 | 5 | 2.0 | 2.1 | 2.0–2.2 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp lengthlist`
