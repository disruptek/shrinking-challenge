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
| Evaluations | 46 | 65 | 61.0 | 60.7 | 60.1–61.3 |
| Shrinking time (ms) | 4.19 | 16.98 | 6.84 | 7.23 | 6.63–7.82 |
| Cases to failure | 2 | 13 | 5.0 | 5.6 | 5.1–6.1 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp reverse`
