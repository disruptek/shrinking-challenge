# Report for Elle std/check on "Bound 5"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/bound5.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[[] [] [] [-1] [-32768]]` |

100% of the runs reached the smallest counterexample, `[[] [] [] [-1] [-32768]]`.

See [every run](/pbt-libraries/elle/reports/bound5.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 53 | 378 | 171.0 | 176.0 | 161.9–190.2 |
| Shrinking time (ms) | 11.01 | 174.56 | 34.88 | 42.01 | 37.18–46.83 |
| Cases to failure | 2 | 22 | 9.0 | 9.6 | 8.6–10.5 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp bound5`
