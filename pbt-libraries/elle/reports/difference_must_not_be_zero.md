# Report for Elle std/check on "Difference Must Not Be Zero"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/difference.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[10 10]` |

100% of the runs reached the smallest counterexample, `[10 10]`.

See [every run](/pbt-libraries/elle/reports/difference_must_not_be_zero.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 110 | 167 | 127.0 | 132.6 | 129.5–135.8 |
| Shrinking time (ms) | 8.47 | 27.59 | 9.51 | 10.22 | 9.76–10.68 |
| Cases to failure | 3 | 15195 | 2386.5 | 3225.9 | 2639.5–3812.4 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp difference_must_not_be_zero`
