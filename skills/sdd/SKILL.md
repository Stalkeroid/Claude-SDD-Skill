---
name: sdd
description: The author's light spec-driven way of work (specs, gates, tests before code, scenarios, traceability). Use to lay it out in a new project (/sdd), or when a step of the process needs its rules or the reason for a rule.
---

# SDD: spec-driven development with gates

For personal use only: one author, who designs, reviews and decides every
gate, and Claude, who writes the code. Team work (several developers,
pull requests, CI) is not described.

A frame, not a filled project: the author fills it with the context of the
project while the work goes on. The method itself lives in the project's
own files once laid out; this skill only lays them out and keeps the
reasons (`WHY.md`).

## Already laid out

When the project already follows this method, change nothing: report
only how its files differ from the templates, and wait for the author's
word on each difference.

## Two levels

- **Full**: everything in `templates/`.
- **Small**: a cut of the full level that fits the project. When Claude
  knows nothing about the project, it proposes the base small set: the
  specs, tests before the code, `logs/decisions.md`, SPEC-GATE and
  TEST-GATE. When it knows something (it has read the project or been
  told), it proposes its own cut and says why each part is in or out.

The author chooses. The laid-out files describe only what is on; at the
small level a gate decision goes to `logs/decisions.md`. A small project
that grows moves to the full level by adding the missing parts from
`templates/`.

## Lay it out in a project

1. Look at the project first. A file that already exists is merged with
   its template, never overwritten.
2. Propose the level (see "Two levels") and wait for the author's choice.
3. Find out the source of the requirements: a document (business logic,
   game design, requirements) or, when there is none, the discussions
   with the author. Ask the author only if the project does not show it.
4. Decide the technical details yourself from the project (the stack, the
   commands of the whole check, the folders of tests and scenarios) and
   name each in one line.
5. Copy what the level holds from `templates/` into the project at the
   same paths and fill every `<...>`. Leave out what does not apply (a
   contract when nothing comes from outside) and say so.
6. When the project already has code without specs, write in
   `docs/VERSION_1.md` in a few lines what already exists; specs come
   only for the parts that change (`CONTRIBUTING.md`, "Special cases").
7. Add the first row of `logs/decisions.md`: the work follows this method,
   with its level and the source of the requirements.
8. Name every value you filled in the chat. Remind the author to commit.

After that, every chat of the project reads its `CLAUDE.md`, which points
to `CONTRIBUTING.md` and `docs/specs/README.md`. Read this skill again
only to lay the method out or to recall why a rule is as it is.

## Files

- `templates/CLAUDE.md`: what every step needs; the checks Claude keeps.
- `templates/CONTRIBUTING.md`: the order of the work, tests, scenarios,
  special cases, code, commits.
- `templates/docs/specs/README.md`: the rules of specs and their template.
- `templates/docs/VERSION_1.md`: the scope of a version.
- `templates/docs/traceability.md`: from a spec point to its tests and
  code.
- `templates/logs/`: decisions, findings, gates.
- `WHY.md`: why each rule is as it is; read before proposing to change one.
