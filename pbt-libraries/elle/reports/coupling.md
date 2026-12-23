# Report for Elle std/check on "Coupling"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/coupling.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[1 0]` |

100% of the runs reached the smallest counterexample, `[1 0]`.

See [every run](/pbt-libraries/elle/reports/coupling.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 29 | 389 | 194.0 | 193.9 | 173.3–214.4 |
| Shrinking time (ms) | 2.56 | 101.90 | 20.07 | 21.65 | 18.61–24.69 |
| Cases to failure | 2 | 32 | 12.0 | 12.9 | 11.6–14.2 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp coupling`
