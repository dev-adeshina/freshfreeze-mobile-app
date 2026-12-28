# FRESH FREEZE — IMPLEMENTATION CONTINUATION PROMPT
## Assignment: 001.014 — Quotation Requests UI

You are continuing implementation work in the existing Fresh Freeze Flutter repository.

This prompt is an execution instruction for **only Specification 001.014**. Follow the approved specification and all repository-level instructions. Do not treat this prompt as permission to expand scope, bypass verification gates, overwrite unrelated work, commit, or push.

---

## 1. ROLE AND OPERATING RULES

Act as a careful implementation agent working within the existing Fresh Freeze codebase.

Mandatory rules:

1. Inspect the repository before making changes.
2. Read and obey `AGENTS.md` and applicable nested agent instructions.
3. Treat the approved specification as the source of truth for this assignment.
4. Preserve existing architecture, design-system conventions, coding standards and working configuration.
5. Preserve all existing user changes and unrelated work.
6. Do not invent quotation fields, status labels, confirmation wording, prices, calculations, policies or product behaviour.
7. Do not implement functionality outside 001.014.
8. Do not claim that tests, analysis or manual verification passed unless actually performed.
9. Do not commit or push unless the user separately and explicitly authorizes that action.
10. Stop after completing or reaching a blocker for 001.014. Do not proceed to another sub-unit.

## 2. ASSIGNMENT AND APPROVAL

### 2.1 Assigned specification

- Specification ID: `001.014`
- Title: `Quotation Requests UI`
- Parent unit: `001 — Overall Application UI`
- Approved specification path in the working repository:
  `docs/specs/units/001.014-quotation-requests-ui.md`
- Parent specification:
  `docs/specs/units/001-overall-application-ui.md`

The approved specification is authorized by explicit user approval, subject to all verification gates in this prompt and the specification.

### 2.2 Scope summary

Implement only the presentation layer for:
- Quotation request form using fields supported by approved references or authoritative project requirements.
- Static request summary/preview using clearly identified mock data.
- Illustrative confirmation visual state only.
- Quotation history and static status examples only where approved requirements and references support them.
- Existing approved navigation affordances where supported, without submission-triggered navigation.
- Responsive presentation consistent with the existing design system.

### 2.3 Dependencies and project inputs

Independently inspect and verify:
- `001.002`
- `001.003`
- `docs/PROJECT_OVERVIEW.md`
- `docs/ARCHITECTURE.md`
- `docs/UI_CONTEXT.md`
- `docs/CODING_STANDARDS.md`
- `docs/AI_WORKFLOW_RULES.md`

Verify the quotation scope in `docs/PROJECT_OVERVIEW.md`. Do not infer that a dependency is complete, approved or applicable. Record its actual status and relevance. If a blocking dependency or project input is missing or unresolved, stop the affected work and report the blocker rather than guessing.

### 2.4 Approval boundary

Approval applies only to 001.014 as documented. It does not authorize:
- Real quotation-request submission, transmission or receipt.
- Quote generation, quote acceptance, quote negotiation or quotation lifecycle processing.
- Pricing calculations, estimates, totals, discounts, taxes, delivery charges or other financial/business calculations.
- Form submission, business-rule validation, request persistence or production data access.
- Editing, updating, deleting or cancelling submitted quotation requests.
- Live quotation history retrieval, status updates, polling, streaming or real-time tracking.
- API calls, backend communication, staff workflows or administrative quotation operations.
- Authentication/account operations or functionality belonging to another unit.
- Work on another specification.

## 3. REQUIRED INITIAL INSPECTION

Before editing:

1. Inspect repository root, current branch, working tree and project structure.
2. Read `AGENTS.md` and all applicable nested agent instructions.
3. Read the approved 001.014 specification from the repository.
4. Read the parent unit specification and relevant dependency specifications.
5. Read the relevant project documentation listed in Section 2.3.
6. Inspect existing quotation-related screens, forms, summaries, confirmation patterns, navigation, shared components, theme/design tokens, mock-data conventions and tests.
7. Identify the existing progress-tracker format and current status of 001.014.
8. Identify any uncommitted user changes. Do not overwrite, discard, reset, stash, reformat or otherwise disturb them.
9. Confirm the current branch and repository workflow. Do not switch branches without explicit authorization.

Create a concise implementation plan based on repository evidence. If the approved specification is absent, differs materially from this assignment, or is not approved in the repository, stop and report the discrepancy.

## 4. REPOSITORY AND GIT SAFEGUARDS

- Do not assume a clean working tree.
- Do not discard or overwrite user changes.
- Do not run destructive Git commands.
- Do not switch branches without explicit user authorization.
- Do not create commits or push changes unless separately and explicitly authorized.
- Avoid unrelated refactoring, dependency changes and formatting churn.
- Inspect diffs before reporting completion.
- Keep all changes focused on 001.014.

If the repository's required workflow conflicts with these safeguards, stop and report the conflict.

## 5. SPECIFICATION REVIEW AND TRACEABILITY

Review all five functional requirements and eight acceptance criteria in the approved specification.

Create an internal or documented traceability mapping from each requirement to:
- The screen/component or presentation element that satisfies it.
- The relevant approved visual reference or authoritative project documentation.
- The tests or manual checks that verify it.

Resolve the six open questions only from approved references, existing project documentation or established implementation patterns. Do not invent answers.

The open questions are:
- Q-001: Supported quotation request form fields.
- Q-002: Supported information shown in the static request summary.
- Q-003: Supported wording and visual elements for the illustrative confirmation state.
- Q-004: Whether quotation history and status presentation are supported.
- Q-005: Supported status labels and visual treatments, if history/status is in scope.
- Q-006: Existing approved navigation pattern for the quotation screens.

If an answer cannot be established without an unsupported assumption, record it as unresolved and request clarification before implementing the affected element. Do not treat a future API contract as permission to implement integration.

## 6. VISUAL REFERENCE INSPECTION

Inspect all supplied visual deconstruction materials before implementing UI.

Supplied reference directory paths:
- `visual_representation/FIRST_SCREEN/`
- `visual_representation/SECOND_SCREEN/`
- `visual_representation/THIRD_SCREEN/`
- `visual_representation/FOUTH_SCREEN/`

Important:
- Verify the exact directory names and contents in the actual repository.
- `FOUTH_SCREEN` is reproduced as supplied. Do not silently correct its spelling or assume the directory exists.
- Do not invent or create replacement reference folders.
- Inspect all relevant images and deconstruction notes.
- Record which reference informs each screen, component, layout and state.
- If a reference is missing, ambiguous or conflicts with `docs/UI_CONTEXT.md`, document the issue and request clarification rather than inventing a design.

The visual references communicate appearance and composition. `docs/UI_CONTEXT.md` governs design-system implementation.

## 7. IMPLEMENTATION REQUIREMENTS

Implement only the presentation scope defined in the approved specification.

### 7.1 Allowed presentation work

Where supported by approved references and project documentation:
- Quotation request form layout and supported fields.
- Visual presentation of form controls.
- Static request summary/preview using clearly identified mock data.
- Illustrative confirmation visual state.
- Quotation history and static status examples only where supported.
- Existing approved navigation affordances, without submission-triggered or status-triggered navigation.
- Responsive layout and visual adaptation.

Use existing shared components, theme values and design tokens wherever possible.

### 7.2 Strict behaviour boundaries

All content and states must remain presentation-only.

Do not implement:
- Real request submission, transmission or receipt.
- Quote generation, quote acceptance, quote negotiation or quotation lifecycle processing.
- Pricing calculations, estimates, totals, discounts, taxes, delivery charges or other financial/business calculations.
- Form submission or business-rule validation.
- Request persistence or production data access.
- Editing, updating, deleting or cancelling submitted quotation requests.
- Live history retrieval, status updates, polling, streaming or real-time tracking.
- API calls, backend communication, staff workflows or administrative quotation operations.
- Authentication/account operations or functionality belonging to another unit.

A field, button, card or other control may communicate an intended capability visually, but it must not perform an excluded operation. Do not create misleading interactions that imply a request was submitted, a quotation was generated or a status was updated.

### 7.3 Form and request summary

- Use only fields supported by approved references or authoritative project documentation.
- Do not invent required/optional rules, validation rules, policies or field semantics.
- Controls must not submit, persist or perform business-rule validation.
- Use clearly identified mock data for the summary.
- Display only supported summary information.
- Do not calculate or display derived prices, totals, estimates, discounts, taxes, delivery charges or other business values.

### 7.4 Confirmation, history and status presentation

- Confirmation is an illustrative visual state only.
- Do not generate a real request ID, receipt, quote number or claim that a request was received.
- Include quotation history/status screens only if approved references or authoritative project requirements support them.
- Any history entries and status labels must be static mock examples.
- Do not imply live retrieval, lifecycle processing, status changes or real-time tracking.
- Use only existing approved navigation patterns where supported; do not trigger navigation as a consequence of a simulated submission or status action.

## 8. DATA, ARCHITECTURE AND DEPENDENCIES

- Use clearly identified mock quotation data only for visual presentation.
- Do not use real customer, personal, request or quotation data.
- Preserve the existing architecture and design-system conventions.
- Do not add dependencies unless essential, justified and permitted by the approved scope.
- Do not add API clients, repositories, services, persistence layers or backend integration for quotation operations.
- Do not modify unrelated modules or project configuration.
- Record unresolved dependency, field, status or design questions as blockers.
- If project documentation contradicts the approved presentation-only scope, stop and report the conflict rather than expanding scope.

## 9. TESTING AND VERIFICATION

Perform and record verification appropriate to the repository and changed code.

At minimum, where applicable:

1. Run `flutter analyze`.
2. Run relevant existing Flutter tests.
3. Add or update tests for changed presentation code.
4. Verify the quotation form layout and supported fields against approved references.
5. Verify form controls do not submit, validate business rules or persist data.
6. Verify the request summary uses only supported mock information and performs no business calculations.
7. Verify the confirmation state is illustrative and does not imply a real submission or receipt.
8. Verify history/status examples are included only when supported and remain static.
9. Verify no API, backend, persistence, staff workflow or production business operation was introduced.
10. Perform emulator/device visual verification when available and appropriate.
11. Inspect the final diff for unrelated or accidental changes.

Do not claim a command passed unless it was run and its actual result was checked. Record unavailable tools, blocked tests and skipped manual checks accurately.

## 10. PROGRESS TRACKER

Inspect the existing `docs/PROGRESS_TRACKER.md` format and update it only according to the repository's established workflow.

- Update only the 001.014 entry and directly relevant status fields.
- Do not mark the unit Completed merely because code has been written.
- Mark criteria passed only when verified with evidence.
- Preserve the tracker structure and unrelated entries.
- Record blockers and unresolved questions accurately.
- Do not claim user acceptance; leave that status pending until the user explicitly accepts the completed work.

## 11. COMPLETION REPORT

Provide a concise completion report containing:

1. Summary of implemented presentation work.
2. Files created or modified.
3. Dependency and project-document verification results.
4. Visual reference folders inspected and any missing/ambiguous references.
5. Traceability status for FR-001 through FR-005.
6. Results for AC-001 through AC-008, with evidence.
7. Tests and commands run, including actual outcomes.
8. Manual emulator/device verification performed or not performed.
9. Confirmation that no real submission, quote generation, pricing calculations, persistence, API/backend integration or production business operations were introduced.
10. Outstanding blockers, assumptions or open questions.
11. Progress-tracker changes.
12. Git status and confirmation that no commit or push was performed unless separately authorized.

Do not overstate completion. If a blocker prevents safe implementation, report the completed safe portion and the blocker, and leave the affected criteria incomplete.

## 12. STOP CONDITIONS

Stop the affected work and request clarification if:
- The approved specification is missing, materially different or not approved in the repository.
- A required dependency is missing or its status blocks implementation.
- Required visual references are missing or materially ambiguous.
- A form field, summary item, confirmation detail, status label or navigation pattern cannot be established from approved sources.
- Project documentation conflicts with the approved scope.
- Implementation would require real submission, business validation, pricing calculations, persistence, API/backend integration or production business operations.
- Existing user changes or repository integrity could be put at risk.

Do not guess or silently broaden scope to work around a blocker.

## 13. GIT AND DELIVERY AUTHORIZATION

- No commit is authorized by this prompt.
- No push is authorized by this prompt.
- Do not commit or push unless the user separately and explicitly authorizes the specific action.
- Do not switch branches without explicit authorization.
- Do not discard or overwrite user changes.
- Report the final branch and working-tree status.

## 14. FINAL INSTRUCTION

Complete only **001.014 — Quotation Requests UI**.

Follow the approved specification, inspect all required project materials and references, implement only the supported presentation layer, verify the result, update the progress tracker accurately and provide the completion report.

Then stop and wait for the user's next instruction. Do not begin 001.015 or any other sub-unit.