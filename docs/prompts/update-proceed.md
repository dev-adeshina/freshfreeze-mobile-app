# FRESH FREEZE — IMPLEMENTATION CONTINUATION PROMPT
## Assignment: 001.013 — Notifications UI

You are continuing implementation work in the existing Fresh Freeze Flutter repository.

This prompt is an execution instruction for **only Specification 001.013**. Follow the approved specification and all repository-level instructions. Do not treat this prompt as permission to expand scope, bypass verification gates, overwrite unrelated work, commit, or push.

---

## 1. ROLE AND OPERATING RULES

Act as a careful implementation agent working within the existing Fresh Freeze codebase.

Mandatory rules:

1. Inspect the repository before making changes.
2. Read and obey `AGENTS.md` and applicable nested agent instructions.
3. Treat the approved specification as the source of truth for this assignment.
4. Preserve existing architecture, design-system conventions, coding standards and working configuration.
5. Preserve all existing user changes and unrelated work.
6. Do not invent requirements, notification fields, categories, priority levels, timestamps or product behaviour.
7. Do not implement functionality outside 001.013.
8. Do not claim that tests, analysis or manual verification passed unless actually performed.
9. Do not commit or push unless the user separately and explicitly authorizes that action.
10. Stop after completing or reaching a blocker for 001.013. Do not proceed to another sub-unit.

## 2. ASSIGNMENT AND APPROVAL

### 2.1 Assigned specification

- Specification ID: `001.013`
- Title: `Notifications UI`
- Parent unit: `001 — Overall Application UI`
- Approved specification path in the working repository:
  `docs/specs/units/001.013-notifications-ui.md`
- Parent specification:
  `docs/specs/units/001-overall-application-ui.md`

The approved specification is authorized by explicit user approval, subject to all verification gates in this prompt and the specification.

### 2.2 Scope summary

Implement only the presentation layer for:
- In-app notification list using clearly identified mock data.
- Read and unread visual states.
- Priority/category indicators only where supported by approved references or authoritative project documentation.
- Notification detail or expanded-content presentation using only supported fields.
- Timestamps or relative-time labels only where supported by references and available mock data.
- Empty state, and loading state only where supported.
- Visual-only notification affordances where supported, without state changes or navigation.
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
- `001.011` and `001.012` for potentially relevant presentation conventions only; do not assume either is a prerequisite unless repository documentation confirms it.

Do not infer that a dependency is complete, approved or applicable. Record its actual status and relevance. If a blocking dependency is missing or unresolved, stop the affected work and report the blocker rather than guessing.

### 2.4 Approval boundary

Approval applies only to 001.013 as documented. It does not authorize:
- Push notification registration, permissions, device tokens or provider setup.
- Receiving or processing remote/push notifications through a production service.
- Read/unread state mutation or persistence.
- Notification deletion, bulk actions or notification-management operations.
- Deep-linking, notification routing or navigation triggered by a notification.
- API or backend integration, production data access or persistence.
- Background notification services, scheduled notifications or real-time updates.
- Work on another specification.

## 3. REQUIRED INITIAL INSPECTION

Before editing:

1. Inspect repository root, current branch, working tree and project structure.
2. Read `AGENTS.md` and all applicable nested agent instructions.
3. Read the approved 001.013 specification from the repository.
4. Read the parent unit specification and relevant dependency specifications.
5. Read the relevant project documentation listed in Section 2.3.
6. Inspect existing notification-related screens, navigation, shared components, theme/design tokens, mock-data conventions and tests.
7. Identify the existing progress-tracker format and current status of 001.013.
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
- Keep all changes focused on 001.013.

If the repository's required workflow conflicts with these safeguards, stop and report the conflict.

## 5. SPECIFICATION REVIEW AND TRACEABILITY

Review all eight functional requirements and eight acceptance criteria in the approved specification.

Create an internal or documented traceability mapping from each requirement to:
- The screen/component or presentation element that satisfies it.
- The relevant approved visual reference or authoritative project documentation.
- The tests or manual checks that verify it.

Resolve the six open questions only from approved references, existing project documentation or established implementation patterns. Do not invent answers.

The open questions are:
- Q-001: Supported notification categories or priority levels.
- Q-002: Fields shown in each notification item.
- Q-003: Fields shown in expanded or detailed content.
- Q-004: Visual treatment distinguishing read and unread notifications.
- Q-005: Whether timestamps or relative-time labels are supported.
- Q-006: Supported empty and loading states.

If an answer cannot be established without an unsupported assumption, record it as unresolved and request clarification before implementing the affected element.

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
- In-app notification list.
- Read and unread visual states.
- Priority/category indicators.
- Notification detail or expanded-content presentation.
- Notification timestamps or relative-time labels.
- Empty state.
- Loading state only where supported.
- Visual-only notification interaction affordances, without state changes or navigation.
- Responsive layout and visual adaptation.

Use existing shared components, theme values and design tokens wherever possible.

### 7.2 Strict behaviour boundaries

All content and states must remain presentation-only.

Do not implement:
- Push notification registration, permissions, device tokens or provider setup.
- Receiving or processing remote/push notifications through a production service.
- Read/unread state updates, mutation or persistence.
- Notification deletion, bulk actions or notification-management operations.
- Deep-linking, notification routing or navigation triggered by a notification.
- API calls, backend communication, production data access or persistence.
- Background notification services, scheduled notifications or real-time updates.

A row, button, chip or other control may communicate an intended capability visually, but it must not perform an excluded operation. Do not create misleading interactions that imply notification state has changed or an action has occurred.

### 7.3 Read/unread and priority presentation

- Use static, clearly identified mock notification data.
- Distinguish read and unread states visually only.
- Do not mutate or persist read/unread state.
- Show priority/category indicators only when supported by approved references or authoritative project documentation.
- Do not invent notification categories, priority levels, fields or timestamps.

### 7.4 Detail, timestamps and empty states

- Present only fields supported by approved references or authoritative project documentation.
- Show timestamps or relative-time labels only where supported and use mock values.
- Implement empty and loading states only to the extent supported by approved references or project documentation.
- Do not imply live retrieval or remote updates.

## 8. DATA, ARCHITECTURE AND DEPENDENCIES

- Use clearly identified mock/sample notification data only.
- Do not use real customer, personal or notification information.
- Do not add push registration, remote notification processing, API, backend, persistence or production data dependencies.
- Do not introduce unnecessary packages.
- Do not modify architecture or shared components beyond what is necessary and justified for this scope.
- Keep mock data and presentation components organized according to existing project conventions.
- Record any missing contract, field, category, priority definition or configuration as an open question or blocker.

## 9. TESTING AND VERIFICATION

Perform and record actual outcomes.

At minimum, where applicable:
1. Run `flutter analyze`.
2. Run relevant existing Flutter tests.
3. Add or update tests for the changed presentation components and visual-only behaviour.
4. Verify the notification list and details/expanded-content presentation using the available emulator/device or project-supported UI test setup.
5. Verify read/unread visual distinction and supported priority/category indicators.
6. Verify supported empty/loading states and timestamps.
7. Verify visual-only affordances do not mutate or persist notification state or trigger navigation.
8. Verify no push, remote notification, API, backend, persistence or background-service integration was introduced.
9. Inspect changed files and final diffs for unrelated modifications.

If a command cannot run, record the exact command, the reason and the resulting limitation. Never report an unperformed check as passed.

## 10. PROGRESS TRACKER

Inspect `docs/PROGRESS_TRACKER.md` and follow its existing format and workflow.

- Update only the 001.013 entry and only when supported by actual verified progress.
- Do not mark the unit Completed merely because implementation work has been written.
- Do not mark acceptance criteria passed without evidence.
- Keep implementation status, test results and outstanding blockers accurate.
- Do not change unrelated tracker entries.

## 11. COMMIT AND PUSH AUTHORIZATION

No commit or push is authorized by this prompt.

Do not:
- Create commits.
- Push branches or tags.
- Open or merge pull requests.
- Rewrite Git history.
- Change branches.

These actions require separate, explicit user authorization.

## 12. COMPLETION REPORT

When implementation is complete, provide a concise report containing:

1. Assignment: `001.013 — Notifications UI`.
2. Files created or modified and the purpose of each.
3. Summary of implemented screens/components.
4. Confirmation that implementation remained presentation-only.
5. Dependency and open-question resolution summary.
6. Visual-reference inspection summary.
7. Test and verification commands with actual outcomes.
8. Acceptance-criteria table for AC-001 through AC-008, with Passed/Failed/Blocked and evidence.
9. Progress-tracker changes.
10. Remaining issues, blockers or deferred items.
11. Confirmation that no commit or push was made.

Do not claim full completion if any mandatory acceptance criterion is failed, blocked or unverified.

## 13. IMPORTANT RESTRICTIONS

- This assignment is limited to 001.013.
- Do not implement push notification registration, permissions, remote notification processing or provider integration.
- Do not mutate or persist read/unread notification state.
- Do not implement notification deletion, bulk actions or notification-management operations.
- Do not implement deep-linking, notification routing or notification-triggered navigation.
- Do not add API/backend integration, production data access or persistence.
- Do not add background notification services, scheduled notifications or real-time updates.
- Do not use real customer or notification data.
- Do not invent categories, priority levels, fields, timestamps, states or visual decisions.
- Do not modify unrelated files or user work.
- Do not commit or push without separate explicit authorization.
- Follow repository instructions and all verification gates.

## 14. FINAL INSTRUCTION

Complete only the approved 001.013 presentation work, or stop and report any blocker that prevents safe implementation. Update the progress tracker accurately, provide the completion report required by Section 12, and then stop.

Do not begin 001.014 or any other unit. Wait for the user's next explicit instruction.