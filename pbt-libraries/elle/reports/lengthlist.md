# Report for Elle std/check on "Length List"

This report was generated with Elle 2.0.0. It covers [this challenge](/challenges/lengthlist.md).

## Normalization

std/check produced 59 distinct counterexamples across 100 failing runs:

| Prevalence | Counterexample |
|---|---|
| 19% | `[900]` |
| 4% | `[0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 … 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 900]` |
| 3% | `[0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 … 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 900]` |
| 3% | `[0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 … 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 900]` |
| 3% | `[0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 … 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 900]` |
| 3% | `[0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 900]` |
| 2% | `[0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 … 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 900]` |
| 2% | `[0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 … 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 900]` |
| 2% | `[0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 … 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 900]` |
| 2% | `[0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 … 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 900]` |

And 49 more.

19% of the runs reached the smallest counterexample, `[900]`.

See [every run](/pbt-libraries/elle/reports/lengthlist.json), with its first failing value.

## Performance

| Metric | Min | Max | Median | Mean | 95% CI |
|---|---|---|---|---|---|
| Evaluations | 29 | 371 | 193.0 | 190.4 | 169.5–211.3 |
| Shrinking time (ms) | 2.68 | 339.56 | 58.67 | 80.88 | 65.84–95.92 |
| Cases to failure | 2 | 5 | 2.0 | 2.1 | 2.0–2.2 |

[How a run is measured](/pbt-libraries/elle/README.md) says what each metric counts.

## Reproduction

From `pbt-libraries/elle`, run:

`elle run.lisp lengthlist`
