# FRESH FREEZE — IMPLEMENTATION CONTINUATION PROMPT

## Assignment: 001.015 — Global Visual States, Responsiveness and Accessibility

You are continuing implementation work in the existing Fresh Freeze Flutter repository.

This prompt is an execution instruction for **only Specification 001.015**. It is part of the continuing implementation sequence for Unit 001 — Overall Application UI. Earlier sub-units, including 001.001, 001.002 and 001.003, have been handled through this established workflow.

Follow the approved specification and all repository-level instructions. Do not treat this prompt as permission to expand scope, bypass verification gates, overwrite unrelated work, commit, push or begin another sub-unit.

---

## 1. ROLE AND OPERATING RULES

Act as a careful implementation agent working within the existing Fresh Freeze codebase.

Mandatory rules:

1. Inspect the repository before making changes.
2. Read and obey `AGENTS.md` and all applicable nested agent instructions.
3. Treat the approved specification as the source of truth for this assignment.
4. Preserve existing architecture, design-system conventions, coding standards and working configuration.
5. Preserve all existing user changes and unrelated work.
6. Do not invent visual states, screen behaviour, responsive breakpoints, design tokens, accessibility exceptions or application requirements.
7. Do not implement functionality outside 001.015.
8. Do not claim that tests, analysis, accessibility checks or manual verification passed unless actually performed.
9. Do not commit or push unless the user separately and explicitly authorizes that action.
10. Do not switch branches without explicit user authorization.
11. Do not reopen or unnecessarily modify completed earlier sub-units.
12. Stop after completing or reaching a blocker for 001.015. Do not proceed to another sub-unit.

The objective is to improve the consistency, responsiveness and accessibility of the existing Unit 001 interface without redesigning the application or changing its established product behaviour.

## 2. ASSIGNMENT AND APPROVAL

### 2.1 Assigned specification

- Specification ID: `001.015`
- Title: `Global Visual States, Responsiveness and Accessibility`
- Parent unit: `001 — Overall Application UI`
- Approved specification path in the working repository:

  `docs/specs/units/001.015-global-visual-states-responsiveness-and-accessibility.md`

- Parent specification:

  `docs/specs/units/001-overall-application-ui.md`

The approved specification is authorized by explicit user approval, subject to all verification gates in this prompt and the specification.

### 2.2 Scope summary

Implement only the presentation-layer improvements required by 001.015.

The assignment covers:

- Reviewing applicable visual states across implemented Unit 001 screens.
- Ensuring applicable loading, empty, error and disabled states are visually consistent with the established design system.
- Improving responsive presentation across the viewport configurations supported by the project.
- Reviewing text readability, text scaling and colour contrast.
- Reviewing interactive touch-target dimensions and spacing.
- Addressing relevant shared-component issues where changes remain within the approved scope.
- Recording screen-by-screen verification results and evidence.

Inspect **every implemented screen belonging to Unit 001**, including screens that are not represented in the four supplied visual-reference directories.

Do not assume that every screen requires all four visual states. Determine which states are applicable based on the screen's purpose, existing implementation and approved requirements.

### 2.3 Dependencies and project inputs

Independently inspect and verify the relevant earlier Unit 001 specifications and existing project documentation.

At minimum, inspect:

- The parent specification for Unit 001.
- Relevant completed Unit 001 sub-unit specifications, including those that define the screens being reviewed.
- `docs/PROJECT_OVERVIEW.md`
- `docs/ARCHITECTURE.md`
- `docs/UI_CONTEXT.md`
- `docs/CODING_STANDARDS.md`
- `docs/AI_WORKFLOW_RULES.md`

Also inspect any other project documentation that is directly relevant to the assigned work.

Do not assume a previous sub-unit is complete, approved or implemented merely because it appears in the sequence. Verify its actual status and relevance from repository evidence.

If a required project input is missing, contradictory or unresolved, record the issue. Stop the affected work if proceeding would require an unsupported assumption.

### 2.4 Approval boundary

Approval applies only to 001.015 as documented.

It does not authorize:

- Redesigning existing screens or introducing a new visual direction.
- Changing approved visual references or product requirements.
- Inventing new screens or implementing missing screens belonging to other sub-units.
- Adding new business functionality or changing existing business behaviour.
- Introducing real API calls, backend communication or production data operations.
- Creating a new global state-management architecture.
- Replacing the existing application architecture.
- Introducing new design tokens or changing established design values without approved evidence.
- Unrelated refactoring, dependency upgrades or project-wide restructuring.
- Implementing work belonging to another specification.
- Committing, pushing or switching branches without the required separate authorization.

## 3. REQUIRED INITIAL INSPECTION

Before editing:

1. Inspect the repository root, current branch, working tree and project structure.
2. Read `AGENTS.md` and all applicable nested agent instructions.
3. Read the approved 001.015 specification from the repository.
4. Read the parent Unit 001 specification.
5. Inspect the relevant earlier Unit 001 specifications and verify their implementation status.
6. Read the relevant project documentation listed in Section 2.3.
7. Identify all implemented screens belonging to Unit 001.
8. Identify shared widgets, reusable components, theme values, typography definitions, colour definitions, spacing conventions and existing visual-state patterns.
9. Inspect existing responsive layout approaches and determine which viewport configurations the project supports.
10. Inspect existing accessibility-related implementation, including touch targets, text scaling and colour contrast where applicable.
11. Identify the existing progress-tracker format and current status of 001.015.
12. Identify any uncommitted user changes. Do not overwrite, discard, reset, stash, reformat or otherwise disturb them.
13. Confirm the current branch and repository workflow. Do not switch branches without explicit authorization.

Create an implementation plan based on repository evidence.

The initial inspection must produce an inventory of the applicable Unit 001 screens. For each screen, record:

- Screen name and relevant source location.
- Its corresponding sub-unit or specification, where identifiable.
- Whether it is implemented, partially implemented or unavailable.
- Applicable visual states.
- Relevant shared components.
- Relevant visual references.
- Known responsiveness or accessibility concerns.

Do not silently exclude a screen because it is not represented in the supplied visual-reference directories.

If the approved specification is absent, materially different or not approved in the repository, stop and report the discrepancy.

## 4. REPOSITORY AND GIT SAFEGUARDS

- Do not assume a clean working tree.
- Do not discard or overwrite user changes.
- Do not run destructive Git commands.
- Do not switch branches without explicit user authorization.
- Do not create commits or push changes unless separately and explicitly authorized.
- Avoid unrelated refactoring, dependency changes and formatting churn.
- Preserve existing architecture, application configuration and working project setup.
- Inspect diffs before reporting completion.
- Keep all changes focused on 001.015.
- Do not modify completed earlier sub-units merely to make unrelated improvements.

If the repository's required workflow conflicts with these safeguards, stop and report the conflict.

## 5. SPECIFICATION REVIEW AND TRACEABILITY

Review all five functional requirements and all nine acceptance criteria in the approved specification.

### 5.1 Functional requirements

Maintain traceability for:

- **FR-001:** Applicable visual states, including loading, empty, error and disabled states.
- **FR-002:** Responsive presentation across supported viewport configurations.
- **FR-003:** Text scaling, readability and colour contrast.
- **FR-004:** Interactive touch-target dimensions and spacing.
- **FR-005:** Screen-by-screen verification and reporting.

For each requirement, identify:

- The screen, widget or shared component affected.
- The existing implementation or issue identified.
- The approved reference or project documentation supporting the expected result.
- The implementation change, if required.
- The test or manual verification method.
- The evidence supporting its final status.

### 5.2 Acceptance criteria

Verify all nine acceptance criteria individually:

- **AC-001:** Applicable visual states are presented consistently.
- **AC-002:** The primary target emulator and at least one additional supported viewport are tested.
- **AC-003:** Layout overflow, clipping, alignment and responsive behaviour are checked.
- **AC-004:** Text scaling and readability are verified.
- **AC-005:** Colour contrast meets the specified accessibility thresholds.
- **AC-006:** Interactive touch targets meet the specified size guideline, or justified exceptions are documented.
- **AC-007:** No out-of-scope API, backend or business behaviour is introduced.
- **AC-008:** Existing architecture, design-system conventions and coding standards are preserved.
- **AC-009:** A screen-by-screen verification record with evidence is produced.

Do not mark a criterion as passed merely because the relevant code was edited. A criterion is passed only when the expected result has been verified.

### 5.3 Open questions

Review and resolve the open questions in the approved specification:

- **Q-001:** Verify the exact spelling and existence of the fourth visual-reference directory: `FOUTH_SCREEN` or `FOURTH_SCREEN`.
- **Q-002:** Establish the supported viewport configurations from project documentation and existing configuration.
- **Q-003:** Identify existing shared visual-state components and determine which should be reused.

Resolve questions using repository evidence, approved references and existing project documentation. Do not invent answers.

If an answer cannot be established, record it as unresolved. Request clarification before implementing the affected element.

### 5.4 Traceability discipline

Maintain an explicit mapping from each FR and AC to the affected implementation and verification evidence.

Where a requirement does not apply to a particular screen, record why it is not applicable rather than treating it as an unverified pass.

## 6. VISUAL REFERENCE INSPECTION

Inspect all supplied visual deconstruction materials before implementing UI changes.

Supplied reference directory paths:

- `visual_representation/FIRST_SCREEN/`
- `visual_representation/SECOND_SCREEN/`
- `visual_representation/THIRD_SCREEN/`
- `visual_representation/FOUTH_SCREEN/`

Important:

1. Verify the exact directory names and contents in the actual repository.
2. `FOUTH_SCREEN` is reproduced as supplied. Do not silently correct its spelling or assume the directory exists.
3. Do not invent or create replacement reference folders.
4. Inspect all relevant images and deconstruction notes.
5. Identify which screens and components each reference represents.
6. Record which reference informs each relevant screen, component or visual state.
7. Inspect the implemented screen even if no matching reference directory exists.
8. If a reference is missing, ambiguous or conflicts with `docs/UI_CONTEXT.md`, document the issue and request clarification rather than inventing a design.

The visual references communicate appearance and composition. `docs/UI_CONTEXT.md` governs design-system implementation.

Do not use the visual references as permission to redesign screens or replace established application-wide design conventions.

## 7. IMPLEMENTATION REQUIREMENTS

Implement only the presentation improvements defined in the approved 001.015 specification.

### 7.1 Visual-state consistency

Review loading, empty, error and disabled states across applicable Unit 001 screens.

For each screen:

- Determine which states are relevant to its purpose.
- Inspect existing state presentation before changing anything.
- Reuse existing approved shared components where appropriate.
- Ensure equivalent states have consistent visual treatment across screens.
- Preserve screen-specific context and content.
- Follow existing typography, colours, spacing, icons, component shapes and design tokens.
- Avoid introducing new visual patterns where an existing approved pattern is available.

Do not force all four states onto every screen.

A state that does not apply to a particular screen must be recorded as Not Applicable, with a brief explanation.

### 7.2 Loading states

Where a loading state is applicable:

- Use the existing approved loading pattern or shared component.
- Maintain consistency in alignment, spacing, colour and visual treatment.
- Ensure the loading presentation does not cause unintended layout shifts or obscure essential content.
- Do not introduce real data loading, API requests or backend operations.

Only implement the visual presentation of loading states within the existing application behaviour.

### 7.3 Empty states

Where an empty state is applicable:

- Use the established empty-state visual pattern where one exists.
- Maintain consistent illustration or icon treatment, typography, spacing and content hierarchy.
- Use only approved or existing empty-state wording.
- Do not invent new business instructions, actions, policies or application behaviour.

If approved wording or visual direction is unavailable, record the issue instead of inventing content.

### 7.4 Error states

Where an error state is applicable:

- Review the existing error presentation.
- Maintain consistent error typography, colours, icons and layout.
- Ensure the error presentation is understandable and does not create visual ambiguity.
- Reuse existing approved error-state components where appropriate.

This assignment concerns **visual error presentation only**.

Do not introduce API error handling, backend error mapping, retry mechanisms, exception-handling architecture or business-specific error logic.

Do not invent error messages or error categories unsupported by the project.

### 7.5 Disabled states

Where disabled controls or elements are applicable:

- Ensure their appearance is consistent with the established design system.
- Preserve existing disabled behaviour.
- Make disabled controls visually distinguishable from active controls.
- Ensure text and relevant visual indicators remain readable.
- Do not change business rules or enable functionality that is intentionally disabled.

### 7.6 Responsive presentation

Review all applicable Unit 001 screens across the viewport configurations supported by the project.

Requirements:

- Determine supported viewport configurations from existing documentation, emulator configuration, project settings or established implementation.
- Do not invent responsive breakpoints.
- Do not introduce arbitrary device categories or screen-width assumptions.
- Preserve the intended content hierarchy and visual composition.
- Prevent unintended overflow, clipping, overlap and inaccessible content.
- Ensure layouts adapt appropriately to the supported viewport sizes.
- Preserve existing design-system spacing and sizing conventions.
- Use the existing responsive layout approach where available.

At minimum, verify:

1. The project's primary target emulator or viewport.
2. At least one additional supported viewport that is meaningfully different.

The additional viewport must be selected based on project support and should help reveal responsive layout problems.

Do not claim responsive coverage for device sizes or configurations that were not actually tested.

### 7.7 Text scaling and readability

Review typography and text behaviour across applicable screens.

Requirements:

- Preserve the established typography system.
- Support the text-scaling behaviour expected by the project and Flutter implementation.
- Ensure increased text scaling does not cause unintended clipping, overlap, hidden content or inaccessible controls.
- Ensure important content remains visible and readable.
- Check long labels, headings, buttons, cards, form fields and other text-heavy components.
- Avoid fixed-height text containers where they prevent content from adapting appropriately.
- Do not arbitrarily reduce font sizes to conceal layout problems.

Do not introduce a new typography system or change approved font definitions without authoritative project evidence.

### 7.8 Colour contrast

Verify the contrast of applicable text and visual interface elements against their backgrounds.

Use the accessibility baselines specified in the approved 001.015 specification:

- Normal text: at least **4.5:1**.
- Large text: at least **3:1**.
- Relevant non-text UI component boundaries and graphical indicators: at least **3:1**, where applicable.

Use WCAG 2.2 AA as the specified reference.

Check applicable text, labels, buttons, icons, input boundaries, disabled-state treatments and other relevant visual indicators.

Do not assume a colour combination passes because it looks readable.

Use an appropriate contrast-checking method or tool and record the result. If a contrast failure is found, correct it using existing approved design-system values where possible.

Do not introduce arbitrary colour values or change global design tokens without approved evidence.

### 7.9 Touch-target dimensions and spacing

Review interactive controls and touch targets across applicable screens.

The baseline is:

- Minimum touch target: **48 × 48 logical pixels**, following the Material guidance specified in the approved requirement.

Check:

- Buttons.
- Icon buttons.
- Navigation controls.
- Interactive list items.
- Cards or other tappable surfaces.
- Form controls.
- Other interactive elements.

Where an existing control does not meet the baseline:

- Correct it where possible without changing its intended visual design or behaviour.
- Preserve appropriate spacing between neighbouring interactive elements.
- Avoid overlapping touch targets.
- Ensure the actual interactive area is usable, not merely the visible icon or decorative element.

If a target cannot reasonably meet the baseline, document the exception and its justification. Do not silently ignore the issue.

### 7.10 Shared components

Reuse existing shared components wherever possible.

If a shared component contains an accessibility, responsiveness or visual-state issue that affects the assigned screens, it may be corrected when all the following conditions are met:

1. The correction directly supports an approved 001.015 requirement.
2. It preserves the component's existing intended behaviour.
3. It follows the approved design system.
4. It does not introduce a new architecture or unrelated functionality.
5. Its effects on other screens using that component are inspected.
6. The change does not expand the assignment into unrelated sub-units.

Do not rewrite or replace shared components merely for stylistic preference.

If a shared-component change would have significant consequences outside the approved scope, stop and request approval before making it.

### 7.11 Screen-by-screen verification record

Create or update a verification record covering every implemented Unit 001 screen inspected.

For each screen, record:

- Screen name.
- Source file or relevant implementation location.
- Relevant sub-unit/specification, where identifiable.
- Applicable visual states.
- Visual-state result.
- Responsive viewport checks.
- Text-scaling result.
- Contrast checks.
- Touch-target checks.
- Shared-component issues identified.
- Changes made.
- Verification evidence.
- Final status.

Use only these statuses:

- `Passed`
- `Failed`
- `Blocked`
- `Not Applicable`

Every Not Applicable result must include a reason.

Every Failed or Blocked result must include a concise explanation.

A screen must not be marked Passed merely because its source code compiles.

## 8. DATA, ARCHITECTURE AND DEPENDENCIES

- Preserve the existing architecture and design-system conventions.
- Reuse existing components, theme values, typography and design tokens.
- Do not introduce new global state-management architecture.
- Do not add API clients, repositories, services, persistence layers or backend integrations.
- Do not add dependencies unless essential, justified and permitted by the approved scope.
- Do not modify unrelated modules or project configuration.
- Do not introduce new business logic to support visual states.
- Do not change existing application behaviour merely to make a visual state easier to implement.
- Do not invent missing screens, content, visual references or requirements.
- Record unresolved dependencies, component issues or design questions as blockers.
- Inspect the effects of shared-component changes across all relevant screens.

If project documentation contradicts the approved scope, stop and report the conflict rather than expanding the assignment.

If a screen is not implemented, record its status. Do not create the missing screen as part of 001.015.

If a required shared component or dependency does not exist, determine whether the requirement can be fulfilled using the existing architecture. Do not create a new architecture or unrelated module to work around the missing dependency.

## 9. TESTING AND VERIFICATION

Perform and record verification appropriate to the repository and changed code.

At minimum, where applicable:

1. Run `flutter analyze`.
2. Run relevant existing Flutter tests.
3. Add or update tests for changed presentation code where appropriate.
4. Verify applicable loading, empty, error and disabled visual states.
5. Verify consistency of equivalent states across applicable screens.
6. Verify the primary target emulator or viewport.
7. Verify at least one additional supported viewport.
8. Check layout overflow, clipping, alignment, overlap and responsive behaviour.
9. Verify text scaling and readability.
10. Verify normal text contrast against the 4.5:1 baseline.
11. Verify large text contrast against the 3:1 baseline.
12. Verify relevant non-text UI contrast against the 3:1 baseline where applicable.
13. Verify interactive touch targets against the 48 × 48 logical-pixel baseline.
14. Record and justify any touch-target exceptions.
15. Verify shared-component changes across the screens that use them.
16. Confirm that existing application behaviour and architecture have been preserved.
17. Confirm that no out-of-scope API, backend, business or production functionality was introduced.
18. Inspect the final diff for unrelated or accidental changes.
19. Complete the screen-by-screen verification record.
20. Verify all nine acceptance criteria individually and provide supporting evidence.

### 9.1 Evidence requirements

Evidence may include:

- Relevant source-code locations.
- Test names and actual test outcomes.
- Flutter analysis output.
- Emulator or device screenshots.
- Viewport dimensions and test configuration.
- Contrast measurement results.
- Touch-target measurements.
- Screen-by-screen verification records.
- Git diff inspection results.

Evidence must correspond to the actual implementation and checks performed.

Do not invent screenshots, measurements, test results or verification outcomes.

### 9.2 Verification limitations

If an emulator, device, accessibility inspection tool or other required verification method is unavailable:

- Record the limitation.
- Identify the affected screen or acceptance criterion.
- Mark the affected verification as Blocked or otherwise accurately describe its status.
- Do not claim that the criterion passed.

Do not claim a command passed unless it was run and its actual result was checked.

## 10. PROGRESS TRACKER

Inspect the existing `docs/PROGRESS_TRACKER.md` format and update it only according to the repository's established workflow.

- Update only the 001.015 entry and directly relevant status fields.
- Do not modify completed earlier sub-unit entries.
- Do not mark the unit Completed merely because code has been written.
- Mark criteria passed only when verified with evidence.
- Preserve the tracker structure and unrelated entries.
- Record blockers and unresolved questions accurately.
- Record the screen-by-screen verification outcome.
- Do not claim user acceptance; leave that status pending until the user explicitly accepts the completed work.

The approved specification records implementation as not started and the acceptance criteria as not yet verified. Confirm the actual repository state before changing these records.

Do not assume the progress tracker is up to date without inspecting it.

## 11. COMPLETION REPORT

Provide a concise but complete completion report containing:

1. Summary of implemented 001.015 improvements.
2. Files created or modified.
3. Repository and project-document inspection results.
4. Relevant earlier Unit 001 specification and dependency verification results.
5. Inventory of implemented Unit 001 screens inspected.
6. Visual-reference folders inspected and any missing or ambiguous references.
7. Traceability status for FR-001 through FR-005.
8. Individual results for AC-001 through AC-009, with evidence.
9. Applicable visual states reviewed and their outcomes.
10. Responsive viewport configurations tested, including their dimensions and actual results.
11. Text-scaling and readability verification results.
12. Contrast measurement results and any outstanding failures.
13. Touch-target verification results and any documented exceptions.
14. Shared components changed and the screens affected by those changes.
15. Tests and commands run, including actual outcomes.
16. Manual emulator/device verification performed or not performed.
17. Screen-by-screen verification record and outstanding failures.
18. Confirmation that no out-of-scope API, backend, business or production functionality was introduced.
19. Outstanding blockers, unresolved questions or limitations.
20. Progress-tracker changes.
21. Git status, current branch and confirmation that no commit or push was performed unless separately authorized.

Do not overstate completion.

If a blocker prevents safe implementation, report the completed safe portion and the blocker, and leave the affected requirements or criteria incomplete.

A successful build or clean static analysis result does not, by itself, prove that the accessibility, responsiveness or visual-state acceptance criteria have passed.

## 12. STOP CONDITIONS

Stop the affected work and request clarification if:

- The approved specification is missing, materially different or not approved in the repository.
- A required project input or dependency is missing and blocks implementation.
- The inventory of applicable screens cannot be established reliably.
- Required visual references are missing or materially ambiguous.
- The fourth reference directory cannot be identified confidently.
- Supported viewport configurations cannot be established from available project evidence.
- An expected visual state cannot be determined from approved requirements or existing implementation.
- A design-system value or accessibility correction would require an unsupported design decision.
- A shared-component change would significantly affect functionality or scope outside 001.015.
- A screen is missing or unimplemented and the requested work would require implementing another sub-unit.
- Project documentation conflicts with the approved scope.
- Implementation would require new business logic, API/backend integration, persistence or production operations.
- Existing user changes or repository integrity could be put at risk.
- A change would require unrelated architectural restructuring or dependency upgrades.

Do not guess or silently broaden scope to work around a blocker.

Where only part of the assignment is blocked, continue with independent work that can be completed safely without relying on the unresolved decision. Clearly identify the blocked portion in the final report.

## 13. GIT AND DELIVERY AUTHORIZATION

- No commit is authorized by this prompt.
- No push is authorized by this prompt.
- Do not commit or push unless the user separately and explicitly authorizes the specific action.
- Do not switch branches without explicit authorization.
- Do not discard, reset, overwrite or otherwise disturb user changes.
- Do not create unnecessary branches or alter repository history.
- Inspect the final working-tree diff.
- Report the final branch and working-tree status.

The completion report must distinguish between implementation completion, verification completion and user acceptance.

## 14. FINAL INSTRUCTION

Complete only **001.015 — Global Visual States, Responsiveness and Accessibility**.

Follow the approved specification and the established Fresh Freeze implementation workflow.

Inspect all applicable implemented Unit 001 screens, including those outside the supplied visual-reference directories.

Implement only the supported visual-state, responsiveness and accessibility improvements. Preserve the existing application architecture, design system, visual direction and behaviour.

Verify all five functional requirements and all nine acceptance criteria. Complete the screen-by-screen verification record, update the progress tracker accurately and provide the completion report.

Do not mark unverified requirements as passed. Do not claim user acceptance.

Then stop and wait for the user's next instruction.

**Do not begin another sub-unit or perform unrelated work.**