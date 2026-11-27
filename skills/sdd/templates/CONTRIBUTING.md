# How we work

The rules of the work: the order of the steps, the tests, the scenarios,
the code and the commits.

## The order of the work

The project is built in a light spec-driven way. The work moves in this
order:

1. **Source.** What the system must do and why comes from the source of
   the requirements: a document, or the discussions with the author,
   each decision recorded in `logs/decisions.md`. The file of the
   current version, `docs/VERSION_N.md`, says what it builds: what is
   in, what is out, and every simplification, also one first decided in
   a spec, under "Simplifications".
2. **Spec.** Each step of the work gets a short spec: one part of the
   system, described so that it can be built and checked on its own. It
   links the place of the source it comes from. The author approves a
   spec before anything is written for it (SPEC-GATE). Its points get
   their rows in `docs/traceability.md`.
3. **Contract.** Only when a part exchanges data with something outside
   the system: the format of that data is written before the tests and
   checked (CONTRACT-GATE).
4. **Tests.** Written from the approved spec, before the code. Every point
   and edge case of a spec has a test. Before TEST-GATE the tests are
   checked against the spec in three full passes. Run before the code
   exists, the new tests must fail, each for the reason it checks, not
   only because the code is missing (TEST-GATE).
5. **Code.** Written against the approved spec, until all tests pass. An
   error found while writing it (by a test, a scenario or a real case)
   goes first into the spec and a test that fails, then into the code; a
   row of `logs/findings.md` without such a test is not a fix.
6. **Check.** The whole check is run, all the tests, not only the new
   ones, so that nothing that worked before is broken. Every condition
   and bound of the new code is named with the test that fails when it is
   removed; one with no such test is a gap to close before the gate (on
   a large code base a mutation testing tool does this). Then the author
   checks the scenarios and passes the checks by the author against how
   things really go (VALIDATION-GATE). After GO the spec is Implemented and its rows of
   traceability are complete.
7. **Version.** When every spec of a version is Implemented, the version
   as a whole passes FINAL-GATE: the whole check passes, the author
   accepts the product as a whole, the README, followed from an empty
   folder, installs and runs it, and the traceability has no empty cell.
   After GO the version is tagged in git. Then the logs of the version
   and its `VERSION_N.md` move to `archive/vN/`, and the next version
   starts with empty logs. The archive is never edited; the tag holds the
   exact state of the version.

A change to an approved spec adds a row to its "Changes" and passes
ADDENDUM-GATE; then the work goes on from step 4 for what changed. A large
new part becomes a child spec, and its parent only narrows the point it
hands over (see `docs/specs/README.md`).

Along the way, decisions about the design and the scope go to
`logs/decisions.md`, errors caught by checks to `logs/findings.md`, and
every gate decision to `logs/gates.md`. When the traceability or a log
grows too large to read, it is split by areas of the system, one file
each.

Small fixes do not need a spec.

## Tests

- **One test, one behaviour.** When a test fails, it is clear what broke.
- **The name says the behaviour**, so that a test report reads as a list
  of rules.
- **Arrange, act, assert.** Every test prepares its data, does one action,
  and checks the result.
- **Every claim of "Then" is checked.** Each claim in the "Then" of the
  spec has its own assert, so that a review only compares the two lists.
- **Independent tests.** A test does not depend on other tests or on the
  order in which they run.
- **Tests do not depend on the code.** They are written from the spec and
  check what a part does, not how it does it inside.
- **Exact, explicit data.** The input and the expected result are written
  out in the test itself, never calculated by the code under test.
- **Only what can really happen.** Cases, tests and scenarios hold only
  situations the real use of the system can have.
- **Checks by the author.** What no automatic test can check before the
  code (how it looks, how it feels, how it plays) gets a check by the
  author in the spec instead: a short list, written as Given - When -
  Then, of what the author does and must see. It is written before the
  code, passed by hand at VALIDATION-GATE and traced like a test. What
  can be measured (speed, frame rate, response time) gets an automatic
  check with a threshold. The logic under it is tested as usual.

## Special cases

- **Existing code without specs.** A spec comes only for a part that
  changes. First the spec of how the part works now, with tests that pass
  from the start, since they fix the present behaviour; then the change
  goes the usual way: a row of "Changes", a test that fails, the code.
- **Urgent fix in a working system.** First a test that reproduces the
  failure and fails; then the fix. The row of the spec's "Changes" and
  the row of `logs/findings.md` go into the same commit; ADDENDUM-GATE is
  decided after.
- **Refactoring.** No spec: every existing test passes with no change.
  A test that has to change means the behaviour changes, and the spec
  comes first.
- **Dependency update.** A small fix: the whole check passes; a change of
  install or run updates the README.
- **Removing a spec.** Status *Removed*, a row of its "Changes",
  ADDENDUM-GATE; its rows of traceability are marked removed. Its number
  is never given again.
- **Speed, safety, reliability.** Points of a spec like any other, each
  with a threshold that can be measured, checked by a test or an
  automatic check.

## Scenarios

A scenario is a longer story of behaviour, played from its beginning to
its end: one for each problem a spec describes (its points and edge
cases), in `<the folder of scenarios>/NNNN/`.

- A scenario is written from the spec and from how things really go,
  never from the code or the tests. It is not fitted to the program.
- Its expected result follows from what happened, and the author
  confirms it.
- Read together, the scenarios of a spec are enough to find its problems
  and write the spec again without knowing it.

The tests run at every change; the scenarios after every change of the
code and at VALIDATION-GATE.

## Code

- **Style.** <the style and its tools>. Public code has docstrings.
- **Logging.** Every decision of the system is logged: what was decided,
  by which rule, with what result, so that it can be understood later.
- **Traceability.** A test and the code that carries out a spec point
  name its number, so that the link from a requirement to its tests and
  code can be found automatically.

## Commits

Commits follow [Conventional Commits](https://www.conventionalcommits.org/),
with the spec number as the scope:

```
<type>(<spec number>): <what was done>

<optional body: 1 to 3 lines on why>
```

- **Types:** `spec` (a spec added or changed), `feat` (new code for a
  spec), `fix` (a bug fix), `test` (tests only), `docs` (other documents),
  `chore` (setup, dependencies).
- **Subject:** in English, imperative, short.
- **Few commits:** one per finished piece of work; related edits go
  together.
- **Only on the author's word:** Claude commits and pushes only when the
  author says so. The commit point is right before writing code; Claude
  reminds the author then.
