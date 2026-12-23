# Report for Elle std/check on "Deletion"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/deletion.md).

## Normalization

std/check produced 1 distinct counterexample across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 100% | `[[0 0] 0]` |

100% of the runs reached the smallest counterexample, `[[0 0] 0]`.

See [every run](/pbt-libraries/elle/reports/deletion.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 22 | 807 | 60.0 | 126.5 | 94.5–158.5 |
| Shrinking time (ms) | 2.97 | 168.32 | 8.22 | 22.18 | 15.39–28.97 |
| Cases to failure | 3 | 229 | 33.0 | 40.0 | 33.5–46.4 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp deletion`
