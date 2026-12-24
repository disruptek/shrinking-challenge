# Report for Elle std/check on "Reverse"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/reverse.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[0 1]` |

100% of the runs reached the smallest counterexample, `[0 1]`.

See [every run](/pbt-libraries/elle/reports/reverse.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 18 | 59 | 54.0 | 50.0 | 48.0–51.9 |
| Shrinking time (ms) | 4.39 | 16.26 | 7.68 | 8.17 | 7.69–8.64 |
| Cases to failure | 2 | 14 | 5.0 | 5.8 | 5.3–6.3 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp reverse`
