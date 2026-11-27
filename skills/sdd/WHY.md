# Why the rules are as they are

Learned on a real project. Read before proposing to change a rule; a rule
is changed only by the author.

## The frame

- **A light SDD at all.** The author reviews and does not write code, and
  wants little to read, but a structure anyone can follow later.
- **One source of the requirements, whatever its form.** Every point of a
  spec must be traceable to something the author said or approved; when
  there is no document, the decisions log is that source.
- **Claude decides technical details, the author decides design.** A
  question with an obvious answer wastes the author's attention; a
  decision that changes what the system does is never Claude's.
- **Documents hold only what the author approved.** The author does not
  reread the documents; anything slipped in silently becomes an
  unreviewed rule of the system.
- **The scope of a version in its own file, simplifications in it.** A
  simplification decided inside one spec is otherwise forgotten when the
  next version lifts it.
- **Personal use only.** One author decides every gate; in a team that
  author would be a bottleneck, and team work is not described.
- **Two levels, the small one fitted to the project.** The full frame is
  heavier than a small project; a process heavier than the work is
  dropped. A fixed small set would not fit every small project.
- **A second /sdd only reports.** A project already laid out holds rules
  the author approved; a merge would change them unasked.

## Specs

- **Short, one part each.** A spec is read whole in one sitting and
  checked against reality; a long one is skimmed.
- **Edited in place, no addendum files.** One spec always holds the whole
  truth of its part; git keeps the history. One row per commit marks
  what reached the history, not every draft.
- **One behaviour in one spec; the parent narrows its point.** Two specs
  describing the same behaviour drift apart and contradict each other.
- **Implemented goes back to Approved on a change.** The status must tell
  the truth while the new tests still fail.
- **Numbers with gaps, never changed.** A child stands beside its parent;
  tests, code and traceability refer to the number.
- **Edge cases numbered.** Every edge case can be named in tests and in
  traceability.

## Gates

- **Only the author decides a gate.** The author is the architect; the
  gates are the points where reality is checked, which only the author
  knows.
- **ADDENDUM-GATE for a change of an approved spec.** A change is seen in
  the log as such, and can still be refused.
- **Claude says when a gate is ready.** The author should not have to ask
  "is that all?".
- **FINAL-GATE on the version as a whole.** Parts that pass one by one can
  still fail together.
- **The archive after a version.** The next version should not reread
  every decision of the last one; the specs and the rules of the work
  already hold what is in force.

## Tests

- **From the spec, before the code.** Tests written after the code check
  the code, not the requirement.
- **Fail for their own reason.** On a real project every test failed at
  TEST-GATE only because the module was missing; later some passed by
  another rule and some checked nothing.
- **Three passes before TEST-GATE.** One pass missed untested claims, a
  test whose data proved the wrong reason, and an extra assert.
- **A found error goes into the spec and a failing test first.** A rule
  added straight to the code after a real case was left with no test and
  no spec.
- **Remove each condition in a copy.** It is the only way to find code no
  test guards.
- **Every claim of "Then" has its assert.** A review only compares two
  lists.
- **Exact, explicit data.** Data computed by the code under test proves
  nothing.
- **Only what can really happen.** Impossible cases add code and tests to
  review for nothing, and mislead.
- **Checks by the author where no test can check.** How a thing looks or
  plays cannot be tested before the code; without a written check such
  points stay unchecked or get empty tests. Written before the code, the
  check still says in advance what "done" means.
- **A mutation tool on a large code base.** Removing each condition by
  hand works for tens of conditions, not for thousands.

## Special cases

- **Existing code: specs only where it changes.** Describing a whole
  existing system first is weeks of work nobody reads; parts nobody
  touches need no spec.
- **Urgent fix: the test first, the papers in the same commit.** The fix
  cannot wait for a gate, but a fix without a test that failed is not a
  fix.
- **Refactoring keeps every test unchanged.** That is the proof that the
  behaviour did not change.
- **A removed spec keeps its number.** Old tests, code and logs still
  refer to it.

## Scenarios

- **Scenarios beside the tests.** The tests say what the code does; only a
  story played whole shows how the program meets a case.
- **Written from the spec and reality, never from the code.** A scenario
  fitted to the code checks nothing; one written from the spec shows
  whether the code meets the problem.
- **The author confirms the expected result.** It follows from what
  happened, not from what the program gives.

## Traces and logs

- **Traceability and point numbers in tests and code.** Where each
  requirement is carried out and checked stays visible and can be found
  automatically.
- **Decisions, findings, gates in three logs, never edited.** Scope,
  errors and gate decisions answer different questions; a changed
  decision gets a new row, so the history stays true.
- **Search the logs before asking or proposing.** The author does not
  remember every decision; circling back to one already made erodes
  trust.
- **"What else to update" table.** One fix kept breaking another until
  every change carried its list of what it touches.
- **Large files split by areas.** One traceability or one log over
  hundreds of specs can no longer be read.
- **Every decision of the system logged.** To understand later why the
  system decided so.
- **Few commits, the commit point before the code.** Every commit is
  something the author looks through.
