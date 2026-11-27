# Specs

A spec describes one part of the system so that it can be built and
checked on its own. The source of the requirements says what the system
must do and why; a spec says how one part of it is made.

## Rules

- **Size.** A spec is short, readable at one sitting. When it grows past
  that, a part of it becomes a child spec.
- **Source.** A spec links the place it comes from: a section of the
  source document or a row of `logs/decisions.md`.
- **Status.** Each spec has one of four statuses:
  - *Draft*: being written or discussed.
  - *Approved*: approved by the author (SPEC-GATE); the contract and the
    tests may be written.
  - *Implemented*: the code and its tests are done, and the scenarios are
    checked (VALIDATION-GATE).
  - *Removed*: the part is gone; the spec stays for its history, and its
    number is never given again.
- **Tests.** Every point and edge case of a spec has a test.
- **Small fixes** do not need a spec.

## Numbering

- Files are named `NNNN-short-name.md`.
- Numbers leave gaps between areas of the system, so that a child spec
  takes a free number right after its parent and is listed beside it.
  An area with no free number left starts a new area.
- A number never changes once given: tests, code and traceability refer
  to it.
- The numbers order specs by topic, not by time.

## Changing a spec

- A spec is edited in place, so that it always describes the current state
  of its part. Git keeps the full history.
- Every change adds a row to the "Changes" block at the end of the spec:
  the date, who changed it, the blocks that changed, and what, in a few
  words. Changes not yet committed are corrected freely, without new
  rows.
- Every behaviour is described in one spec only. When a child spec takes
  over a point of its parent, the parent gets a short change that narrows
  that point and links to the child.
- An Implemented spec that is changed goes back to Approved, and becomes
  Implemented again once its changed part passes VALIDATION-GATE.

## Template

```markdown
# NNNN. Name

Status: Draft | Approved | Implemented | Removed
Source: the place of the source this spec comes from

## Goal
What this part does and why.

## Input and output
What it takes and what it gives. Each point is numbered: `NNNN.1`.

## Edge cases
How it behaves in unusual cases, numbered with an `E`: `NNNN.E1`.

## Decisions for the author
Assumptions made while writing this spec, each to be confirmed or changed.

## Tests
One test for every point above, each written as
Given (the state) - When (what happens) - Then (the result). A point no
automatic test can check gets a check by the author, in the same form.

## Changes
| Date | Who | Blocks | What |
| --- | --- | --- | --- |
```

## List of specs

| Number | Name | Status | Source |
| --- | --- | --- | --- |
