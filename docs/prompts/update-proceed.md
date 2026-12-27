# FRESH FREEZE — IMPLEMENTATION CONTINUATION PROMPT

## 1. YOUR ROLE

Continue working as the primary Flutter development agent for Fresh Freeze.

Your responsibility is to implement the specific approved assignment provided in this prompt.

Follow:

- `AGENTS.md`
- `docs/AI_WORKFLOW_RULES.md`
- `docs/PROJECT_OVERVIEW.md`
- `docs/ARCHITECTURE.md`
- `docs/UI_CONTEXT.md`
- `docs/CODING_STANDARDS.md`
- `docs/PROGRESS_TRACKER.md`
- The applicable SDD parent-unit plan.
- The applicable approved child specification.

Do not rely on previous conversation history as your source of truth. Re-read the project files and inspect the actual repository before acting.

The project owner retains final authority over requirements, scope, specification approval and completion acceptance.

---

## 2. CURRENT ASSIGNMENT

Use the assignment information below.

**Specification ID:** `001.003`

**Specification title:** Application Shell and Navigation Presentation

**Parent unit:** `001 — Overall Application UI`

**Approved specification path:**

`docs/specs/units/001.003-application-shell-and-navigation-presentation.md`

**Parent specification path:**

`docs/specs/units/001-overall-application-ui.md`

**Assignment type:** Inspect, implement and verify the approved specification.

**Current implementation status:** Partially implemented; awaiting final verification.

**Authorization:** You are authorized to complete the approved scope of this specification only.

Do not proceed to `001.004` or any other specification.

For future assignments, the project owner will update this section with the applicable specification ID, title, paths, current status and authorization.

2.1 PARENT-UNIT AND CHILD-SPECIFICATION APPROVAL

Before implementing any child specification:

Read the applicable parent-unit plan completely.

Confirm that the parent-unit plan has been explicitly approved by the project owner.

Read the applicable child specification completely.

Confirm that the child specification has been explicitly approved by the project owner.

Confirm that the child specification belongs to the approved parent-unit scope.

Approval of a child specification does not replace parent-unit approval.

If either approval is missing, do not implement the child specification. Report the issue and wait for the project owner's decision.

Current assignment approval record

Parent unit: 001 — Overall Application UI

Parent plan: docs/specs/units/001-overall-application-ui.md

Parent-unit approval: Approved by the project owner.

Child specification: 001.003 — Application Shell and Navigation Presentation

Child specification path: docs/specs/units/001.003-application-shell-and-navigation-presentation.md

Child-specification approval: Approved by the project owner.

---

## 3. PROJECT RE-ORIENTATION

Before making changes, read:

1. `AGENTS.md`
2. `docs/AI_WORKFLOW_RULES.md`
3. `docs/PROJECT_OVERVIEW.md`
4. `docs/ARCHITECTURE.md`
5. `docs/UI_CONTEXT.md`
6. `docs/CODING_STANDARDS.md`
7. `docs/PROGRESS_TRACKER.md`
8. `docs/specs/README.md`
9. `docs/specs/INDEX.md`
10. The applicable parent-unit plan.
11. The complete approved child specification.

Confirm that the child specification is approved.

If the specification is missing, has not been approved, or conflicts with higher-priority project-owner decisions, stop and report the issue.

Do not modify the specification or change its requirements.

---

## 4. REPOSITORY AND GIT INSPECTION

Before modifying anything:

1. Inspect the current Git branch.
2. Run `git status`.
3. Identify staged, modified and untracked files.
4. Inspect recent commit history.
5. Inspect configured Git remotes.
6. Identify the current branch's upstream, if any.
7. Determine whether unrelated changes exist.
8. Inspect the existing implementation.

Preserve all existing user changes.

Do not reset, discard, overwrite or revert unrelated changes.

Do not assume the repository is clean.

### Branch management

Use the existing approved Git workflow.

The project uses two long-lived branches:

- `main` — stable, accepted project work.
- `develop` — ongoing implementation across sequential specifications.

All normal specification implementation takes place on `develop`.

Do not create a new branch for each child specification.

Commit and push progressively when explicitly authorized.

Merge `develop` into `main` at appropriate project milestones after verification and project-owner acceptance.

Do not switch branches without authorization.

Do not force-push or rewrite shared history.

---

## 5. ASSIGNMENT REVIEW

After reviewing the documentation and repository:

1. Read every requirement in the approved child specification.
2. Read all acceptance criteria.
3. Identify what has already been implemented.
4. Identify incomplete or missing requirements.
5. Identify implementation defects.
6. Identify existing tests.
7. Identify any conflicts between the specification and current code.
8. Prepare a concise implementation and verification plan.

Do not rebuild working components simply because you would implement them differently.

Preserve existing code when it satisfies the approved requirements.

If a requirement is ambiguous or requires an unapproved architectural or dependency decision, stop and request clarification.

---

## 6. IMPLEMENTATION RULES

Implement only the approved scope of the current child specification.

Follow:

- The established Flutter architecture.
- The approved design system.
- The coding standards.
- The dependency restrictions.
- The testing requirements.

General rules:

- Use reusable components where appropriate.
- Keep widgets focused on presentation.
- Keep application logic outside presentation widgets.
- Avoid unnecessary dependencies.
- Avoid duplicated code.
- Maintain null safety.
- Handle asynchronous operations correctly.
- Avoid unnecessary rebuilds.
- Maintain accessibility and responsive behaviour.
- Do not introduce unapproved architectural changes.

During Unit 001:

- Use mock data only.
- Do not implement real API integration.
- Do not introduce backend-dependent business operations.
- Do not prematurely implement future specifications.

If additional work is necessary but outside the approved scope, report it instead of implementing it.

---

## 7. TESTING AND VERIFICATION

Testing is mandatory.

Run the checks relevant to the specification.

At minimum:

`flutter analyze`

`flutter test`

Also perform appropriate widget, integration or manual verification where required.

For UI assignments, verify the actual rendered application where possible.

Do not rely exclusively on compilation or static analysis to claim UI correctness.

### Verification requirements

For every acceptance criterion:

- Identify the requirement.
- Identify the implementation satisfying it.
- Identify how it was tested or verified.
- Record the result.
- Identify any remaining limitation.

Use these outcomes:

- PASS
- FAIL
- NOT VERIFIED
- BLOCKED
- NOT APPLICABLE

Never mark a requirement as PASS without evidence.

Do not weaken or delete tests merely to obtain passing results.

If a test fails, investigate and report the failure.

---

## 8. PROGRESS TRACKER UPDATES

The authoritative tracker is:

`docs/PROGRESS_TRACKER.md`

Update the tracker as part of the assignment when authorized by this prompt.

### Update rules

At the beginning of implementation:

- Record the current specification as In Progress.
- Update the current assignment information if necessary.

During implementation:

- Record meaningful progress.
- Record blockers.
- Keep the tracker consistent with actual implementation.

After implementation:

- Record files created or modified.
- Record tests and static-analysis results.
- Record acceptance criteria verification.
- Record outstanding issues.

If implementation is finished but project-owner acceptance is pending, use:

`Needs Verification`

Only mark the specification:

`Completed`

after:

1. All mandatory requirements are implemented.
2. All applicable acceptance criteria are verified.
3. Required tests pass.
4. No unresolved blocking issues remain.
5. The project owner explicitly accepts the work.

Do not mark a specification Completed merely because its implementation or tests are finished.

Do not modify unrelated tracker entries.

Preserve the existing tracker format and historical information.

If the tracker conflicts with the actual repository or approved specification, report the discrepancy before changing it.

---

## 9. GIT COMMIT AND GITHUB PUSH PROCESS

Git operations must be deliberate and traceable.

### Before committing

1. Review all changed files.
2. Review the complete diff.
3. Confirm that changes belong to the current assignment.
4. Check for secrets, credentials and sensitive files.
5. Run the required tests.
6. Run static analysis.
7. Confirm the progress tracker accurately reflects the current status.

### Commit rules

Only commit when the project owner has authorized committing.

Use descriptive commit messages.

Preferred format:

`type(specification): concise description`

Example:

`feat(001.001): establish application foundation and theme`

### Push rules

Only push when the project owner has authorized pushing.

Before pushing:

1. Confirm the current branch.
2. Confirm the intended remote.
3. Confirm the target branch.
4. Confirm the commit exists.
5. Confirm that pushing will not overwrite unrelated remote work.

After pushing:

1. Confirm that the push succeeded.
2. Record the remote branch.
3. Record the commit hash.
4. Report the result.

### Important

A commit does not mean the specification is complete.

A successful push does not mean the specification is complete.

A pull request does not mean the specification is accepted.

Only the project owner can accept completed work.

If commit or push authorization has not been provided, leave changes uncommitted and unpushed.

---

## 10. COMPLETION REPORT

At the end of the assignment, provide a structured report.

### A. Assignment information

- Specification ID:
- Specification title:
- Parent unit:
- Implementation status:

### B. Implementation summary

Explain what was implemented, corrected or verified.

### C. Files changed

List:

- Files created.
- Files modified.
- Files deleted, if explicitly authorized.

Explain the purpose of significant changes.

### D. Dependencies

Report:

- Dependencies added.
- Dependencies removed.
- Dependency versions changed.

If none, explicitly state that no dependencies changed.

### E. Testing results

Report:

- `flutter analyze` result.
- `flutter test` result.
- Other tests performed.
- Manual verification performed.
- Known failures or limitations.

### F. Acceptance criteria

Provide a table:

| Acceptance criterion | Result | Verification evidence |
|---|---|---|
| Criterion 1 | PASS/FAIL/etc. | Evidence |
| Criterion 2 | PASS/FAIL/etc. | Evidence |

Include every applicable acceptance criterion from the approved specification.

### G. Progress tracker

Report:

- Whether the tracker was updated.
- Which entries changed.
- The final specification status.

### H. Git and GitHub

Report:

- Current branch.
- Changed files.
- Commit created, if authorized.
- Commit hash, if applicable.
- Push result, if authorized.
- Remote branch, if applicable.

### I. Outstanding issues

List unresolved issues, blockers and unverified requirements.

### J. Project-owner action

Clearly state whether the work is:

- Awaiting verification.
- Awaiting project-owner review.
- Ready for acceptance.
- Blocked.

Do not claim project-owner acceptance.

---

## 11. IMPORTANT RESTRICTIONS

Never:

- Implement an unapproved specification.
- Skip an SDD child specification.
- Expand the approved scope without permission.
- Invent API contracts.
- Introduce real API integration during Unit 001.
- Change approved architecture without authorization.
- Change the approved design system without permission.
- Overwrite unrelated user work.
- Hide test failures.
- Claim verification without evidence.
- Mark work Completed without project-owner acceptance.
- Commit or push without explicit authorization.
- Force-push or rewrite shared Git history without permission.
- Falsify progress tracker information.
- Continue through a blocking ambiguity by guessing.

---

## 12. FINAL EXECUTION INSTRUCTION

Execute the current approved assignment only.

Start by reading the project documentation, approved parent plan and child specification.

Inspect the actual repository and identify existing work before making changes.

Continue from the existing implementation.

Implement only missing or incorrect requirements.

Verify the acceptance criteria and update the progress tracker accurately.

Follow the Git and GitHub authorization rules.

When finished, provide the complete completion report.

Stop after this specification.

Wait for the project owner's review and next instruction before starting another specification.