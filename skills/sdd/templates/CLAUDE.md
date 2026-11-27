# CLAUDE.md

## How we work

The project is built by the spec-driven way in `CONTRIBUTING.md`: the
order of the work, the tests, the scenarios, the code and the commits.
Read the part you need before acting. Specs follow
`docs/specs/README.md`. Only the author decides a gate (GO, REVISE, STOP).

The source of the requirements: <the document, or "the discussions with
the author, each recorded in `logs/decisions.md`">.

## Who decides

The author designs and reviews; Claude writes the code. Between options,
less for the author to review decides. Claude runs the process itself and
asks the author only what is theirs: design (what the system does, its
parts and borders, scope, trade-offs that change behaviour), gate
decisions, confirming expected results, commits. Technical details with
an obvious answer Claude checks in the project, decides, and names each in
one line. When a gate has no open questions, Claude says it is ready and
proposes the decision.

## What goes into documents

- Documents (the source, the specs, the READMEs) hold only what the
  author said or approved. Every addition of Claude's own (a derivation,
  a clarification, a restated wording) is named to the author in the same
  reply, each one. A new idea is asked first, never written in; an
  ambiguous statement of the author is asked about, not interpreted.
- No examples, analogies or loose figures in the source and the specs;
  exact values a rule depends on stay.
- Before any question or proposed change, search the source, the specs
  and the logs (and `archive/`). Ask only when the answer is absent or
  ambiguous. Never circle back on a decision already made: quote its
  date instead.
- A deferred item goes to "Open questions" of `docs/VERSION_N.md`.
- After editing a document, check its cross-references; when a term
  changes, check every use of it.

## No code without a test

Checks kept by Claude at every spec (the details are in
`CONTRIBUTING.md`):

1. An error found while writing code (a test, a scenario, a real case)
   goes first into the spec and a test that fails, then into the code.
   Never fix the code first and log it in `logs/findings.md` alone.
2. Before TEST-GATE, check the tests against the spec in three full
   passes: every point and edge case has a test, every claim of each
   "Then" has its assert, the Given and When match the spec, no assert
   checks more than the "Then" says.
3. At TEST-GATE, every new test must fail for the reason it checks, not
   only because the code is missing; when a whole module is missing,
   check each test against what would make it pass wrongly (another rule
   covering the same case, data too small, data that hides the point).
   Only tests that fix the present behaviour of existing code pass from
   the start.
4. Before VALIDATION-GATE, list every condition and bound of the new
   code with the test that fails when it is removed (remove it in a copy
   and run the tests). A condition no test catches is a gap: a spec
   point without a test, or a test that checks nothing.

## When something changes

A change is done only when everything it touches is updated with it.

| What changed | Also update |
| --- | --- |
| The source of the requirements | The specs whose points come from it; `docs/VERSION_N.md` if the scope moves; a row in `logs/decisions.md` |
| A decision agreed in a discussion | A row in `logs/decisions.md`; the specs it touches |
| The scope of a version | `docs/VERSION_N.md` and a row in `logs/decisions.md` |
| A new spec | Its row in `docs/specs/README.md`; its rows in `docs/traceability.md`; SPEC-GATE in `logs/gates.md` |
| An approved spec | A row of its "Changes"; ADDENDUM-GATE in `logs/gates.md`; then the tests, `docs/traceability.md` and the code for what changed |
| A contract | Its scenarios, the spec that refers to it, `docs/traceability.md` |
| A test | Its "Then" in the spec, claim by claim; `docs/traceability.md` |
| The code | Its docstrings; `docs/traceability.md` if a name moves; a change of behaviour needs a spec first |
| Dependencies, install or run | "Getting started" in `README.md` |
| A rule of the work | `CONTRIBUTING.md` and a row in `logs/decisions.md` |
| A gate decided | A row in `logs/gates.md`; the status in the spec and in `docs/specs/README.md` |
| An error caught by a check | A row in `logs/findings.md` |

Before every commit, the whole check passes:

```
<the commands of the whole check: tests, linter, formatter>
```

## Where things are

- `README.md`: what the project is, how to install and run it, the layout.
- `CONTRIBUTING.md`: how we work.
- <the source of the requirements, if it is a document>
- `docs/VERSION_N.md`: the scope of the current version.
- `docs/specs/`: the specs; `docs/specs/README.md` holds their rules,
  template and list.
- `docs/traceability.md`: from each spec point to its tests and code.
- `logs/`: `decisions.md`, `findings.md`, `gates.md` of the current
  version.
- `archive/vN/`: the logs and the scope of each finished version; read
  only when a step needs them.
