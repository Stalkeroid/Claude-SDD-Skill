# Gates

A gate is a point where the work stops until the author decides whether it
moves on. Claude prepares what the gate needs and says when it is ready;
only the author decides.

Decisions:

- **GO**: the work moves on.
- **REVISE**: the work goes back; the decision names what is to be fixed.
- **STOP**: the work is dropped.

## Gates of the process

| Gate | When | The author checks | After GO |
| --- | --- | --- | --- |
| SPEC-GATE | A spec is written | It matches how things really go; its decisions for the author are answered | Spec status: Approved |
| CONTRACT-GATE | Only for a spec with a contract: the contract is written, the tests are not | The contract matches the spec and passes its check | The tests are written |
| ADDENDUM-GATE | An approved spec is changed (a row of its "Changes") | The change is right and does not break the rest of the spec | The spec is Approved, with the change |
| TEST-GATE | The tests are written, the code is not | The tests cover every point of the spec; every new test fails, for the reason it checks | The code is written |
| VALIDATION-GATE | The code is written, the whole check passes | The results of the scenarios and of the checks by the author match how things really go | Spec status: Implemented |
| FINAL-GATE | Every spec of a version is Implemented | The whole check passes; the product as a whole is accepted; the README, followed from an empty folder, installs and runs it; the traceability has no empty cell | The version is tagged in git and its logs move to `archive/vN/` |

Verification and validation are two different checks:

- **Verification**: is the part built right, as the spec says? The tests
  and the scenarios check it.
- **Validation**: is it the right thing? Only the author checks it: a spec
  on its scenarios, a version as a whole.

## Decisions

| Date | Gate | Spec | Decision | Reason |
| --- | --- | --- | --- | --- |
