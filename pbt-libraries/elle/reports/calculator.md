# Report for Elle std/check on "Calculator"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/calculator.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[/ 0 [+ 0 0]]` |

100% of the runs reached the smallest counterexample, `[/ 0 [+ 0 0]]`.

See [every run](/pbt-libraries/elle/reports/calculator.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 130 | 847 | 262.5 | 295.4 | 265.3–325.6 |
| Shrinking time (ms) | 10.46 | 276.72 | 26.04 | 33.96 | 27.39–40.53 |
| Cases to failure | 2 | 44 | 6.0 | 9.3 | 7.7–11.0 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp calculator`
