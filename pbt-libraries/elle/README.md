# Elle std/check

[Elle](https://github.com/elle-lisp/elle) is a Lisp with a bytecode VM and a JIT.
Its standard library holds `std/check`, a property-based testing library written in Elle.

## The Shrinking Approach of std/check

A generator is a function of `draw`, and `(draw n)` answers an integer from 0 to `n` less one.
The sequence of answers, the choices, decides the value. Choice 0 is the simplest answer to every draw.

The shrinker edits the choices and runs the generator again, so shrinking is integrated:
a shrunk value always obeys the constraints of its generator, through `map`, `bind` and `filter`.
A sequence is simpler when it holds fewer choices, or as many and a smaller one at the first difference.
By default the shrinker runs at most 1000 candidates.

A generator can also reflect: `check:reflect` answers the choices that make a given value.
The tests here use it to show that each generator makes the smallest known counterexample.

## Implemented Challenges

| Challenge | Code | Report |
|---|---|---|
| [binheap](/challenges/binheap.md) | [binheap.lisp](/pbt-libraries/elle/challenges/binheap.lisp) | [binheap.md](/pbt-libraries/elle/reports/binheap.md) |
| [bound5](/challenges/bound5.md) | [bound5.lisp](/pbt-libraries/elle/challenges/bound5.lisp) | [bound5.md](/pbt-libraries/elle/reports/bound5.md) |
| [calculator](/challenges/calculator.md) | [calculator.lisp](/pbt-libraries/elle/challenges/calculator.lisp) | [calculator.md](/pbt-libraries/elle/reports/calculator.md) |
| [coupling](/challenges/coupling.md) | [coupling.lisp](/pbt-libraries/elle/challenges/coupling.lisp) | [coupling.md](/pbt-libraries/elle/reports/coupling.md) |
| [deletion](/challenges/deletion.md) | [deletion.lisp](/pbt-libraries/elle/challenges/deletion.lisp) | [deletion.md](/pbt-libraries/elle/reports/deletion.md) |
| [difference](/challenges/difference.md) | [difference.lisp](/pbt-libraries/elle/challenges/difference.lisp) | [difference_must_not_be_zero.md](/pbt-libraries/elle/reports/difference_must_not_be_zero.md) |
| | | [difference_must_not_be_small.md](/pbt-libraries/elle/reports/difference_must_not_be_small.md) |
| | | [difference_must_not_be_one.md](/pbt-libraries/elle/reports/difference_must_not_be_one.md) |
| [distinct](/challenges/distinct.md) | [distinct.lisp](/pbt-libraries/elle/challenges/distinct.lisp) | [distinct.md](/pbt-libraries/elle/reports/distinct.md) |
| [large union list](/challenges/large_union_list.md) | [large_union_list.lisp](/pbt-libraries/elle/challenges/large_union_list.lisp) | [large_union_list.md](/pbt-libraries/elle/reports/large_union_list.md) |
| [length list](/challenges/lengthlist.md) | [lengthlist.lisp](/pbt-libraries/elle/challenges/lengthlist.lisp) | [lengthlist.md](/pbt-libraries/elle/reports/lengthlist.md) |
| [nested lists](/challenges/nestedlists.md) | [nestedlists.lisp](/pbt-libraries/elle/challenges/nestedlists.lisp) | [nestedlists.md](/pbt-libraries/elle/reports/nestedlists.md) |
| [reverse](/challenges/reverse.md) | [reverse.lisp](/pbt-libraries/elle/challenges/reverse.lisp) | [reverse.md](/pbt-libraries/elle/reports/reverse.md) |

The [summary](/pbt-libraries/elle/reports/summary.md) holds one row for each report.
Eleven of the thirteen properties shrink to the smallest counterexample in every run.
`deletion` does in 99% of the runs, and `binheap` in 93%.

## How a Run Is Measured

A report covers 100 failing runs. It tries the seeds 1, 2, 3 and on, and keeps each seed whose run fails.
Each run tests at most 100 random cases, and the shrinker keeps its default limit of 1000 candidates.

`check:run` normally tests every small case before any random one. That finds several of these
counterexamples already shrunk, so each run here sets `:depth 0`, which leaves only the case whose choices are all 0.
It then normally tests cases that hold pairs of edges, such as the least and the greatest integer.
Many seeds would fail first on the same few of them, so each run here sets `:pairs 0`, which leaves them out.
So a failing run starts from a random case, unless the case of zeros fails.

| Field of a JSON record | Holds |
|---|---|
| `seed` | the seed of the run; `check:run` with it and the options above repeats the run |
| `original` | the first failing value |
| `shrunk` | the value the shrinker ended on |
| `evaluations` | how often the property ran from the first failing case on, that case included |
| `cases` | how many cases ran to find the failure, over this seed and the passing seeds since the last record |
| `milliseconds` | the time from the first failure to the end of the run |
| `minimal` | `false` when the limit of 1000 candidates stopped the shrinker |

`evaluations` leaves out the last replay, by which `check:run` looks for a flaky property.
It also leaves out a candidate that a filter in the generator rejects, because the property never sees it.
A candidate that the property itself skips counts.

The times are from an AMD Ryzen 9 7950X under Linux, with a release build of Elle and all the challenges
running at once. Other programs kept about a third of its threads busy, and a busier machine can double a time.
The times include the JIT's warm-up. Everything else in a record repeats exactly.

## Choices That Affect the Results

- The smallest counterexample is the simplest one in the order of `std/check`. For `bound5` that is
  `[[] [] [] [-1] [-32768]]`, because an empty array is simpler and -1 is simpler than -32768.
- Two close integers are rare in a wide range, and `difference` needs them to fail.
  So it draws a magnitude `w` from 0 to 30 first, then an integer from 1 to 2^(w+1) less one.
  Ranges that do not overlap, from 2^w up, shrink worse: many runs then end on pairs such as `[16 17]`.
- `lengthlist` draws the length and binds the array to it, as the challenge asks.
  Deleting an element alone then leaves the length too high, and lowering the length alone drops the last element.
  One step of the shrinker does both: it lowers a choice by `k` and deletes `k` later choices.
- The test suite of `std/check` holds a version of each of these challenges, some with smaller ranges.
  Its shrinker was therefore written with them in view.

## Running the Challenges

Put `elle` on the `PATH`, and work in `pbt-libraries/elle`. The `check:run` of that `elle` must take `:pairs`.

```sh
elle run.lisp                       # every challenge, then the summary
elle run.lisp bound5 reverse        # some challenges
elle run.lisp --runs 20 --out DIR   # fewer runs, written to DIR
elle run.lisp --list                # the name of each challenge
elle run.lisp --summary             # the summary alone, from the JSON of earlier runs
```

The challenges do not depend on each other, so they can run at the same time:

```sh
elle run.lisp --list | xargs -P 8 -n 1 elle run.lisp && elle run.lisp --summary
```

Run the tests with:

```sh
for t in tests/*.lisp; do elle "$t" || exit 1; done
```
