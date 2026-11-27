# SDD skill for Claude Code

A skill for a light spec-driven way of work with Claude. Every part of a
project gets a short spec, the author approves it at a gate, tests are
written from the spec before the code, and every requirement is traced to
its tests and code. The skill lays this frame out in a project, at a full
or a small level; the author fills it with the project's context as the
work goes on.

It is made for one author working with Claude: the author designs,
reviews and decides every gate, Claude writes the code. Team work is not
described.

## Install

Download or clone this repository and run in its folder, on Windows:

```
powershell -ExecutionPolicy Bypass -File install.ps1
```

on Linux and macOS:

```
sh install.sh
```

It copies `skills/sdd/` into `~/.claude/skills/`, so the skill works in
every project. Restart Claude Code. To use it in one project only, copy
`skills/sdd/` into `.claude/skills/` of that project instead.

## Use

In a new or existing project, type:

```
/sdd
```

Claude reads the project, proposes a level, lays out the files from
`templates/`, fills in what the project shows, and names every filled
value in the chat. From then on every chat of the project follows its
`CLAUDE.md`. In a project already laid out it only reports the
differences.

## Files

```
SDD-Skill/
├── README.md                     this file
├── LICENSE                       MIT
├── install.ps1                   installer for Windows
├── install.sh                    installer for Linux and macOS
└── skills/
    └── sdd/
        ├── SKILL.md              what Claude does when the skill runs
        ├── WHY.md                why each rule is as it is
        └── templates/            copied into the project
            ├── CLAUDE.md         who decides, documents, the checks Claude keeps, what to update on a change
            ├── CONTRIBUTING.md   the work, tests, scenarios, special cases, commits
            ├── docs/
            │   ├── VERSION_1.md      the scope of a version
            │   ├── traceability.md   from each spec point to its tests and code
            │   └── specs/
            │       └── README.md     the rules of specs, their template and list
            └── logs/
                ├── decisions.md  decisions about design, scope and the work
                ├── findings.md   errors caught by checks
                └── gates.md      the gates and every gate decision
```

## License

MIT: anyone may use, change and share it, keeping the copyright notice.
