# Implementation Continuation — 002.005 Promotional Package Selection State

## Assignment

**Current authorized assignment:**

`002.005 — Promotional Package Selection State`

Read and follow this continuation instruction together with the approved specifications and repository instructions:

- `002.005 — Promotional Package Selection State`
- The approved Unit 002 parent specification
- `AGENTS.md`
- `docs/PROJECT_OVERVIEW.md`
- `docs/ARCHITECTURE.md`
- `docs/UI_CONTEXT.md`
- `docs/CODING_STANDARDS.md`
- `docs/AI_WORKFLOW_RULES.md`

The approved child specification is the source of truth for scope, requirements, implementation decisions, acceptance criteria, and stop conditions.

If this continuation file conflicts with the approved specification or repository instructions, follow the higher-authority instruction and report the conflict.

## 1. Role and Execution Rules

Act as the implementation agent for the Fresh Freeze Flutter project.

- Inspect the repository before making changes.
- Preserve existing project work and established conventions.
- Implement only the current authorized assignment, `002.005`.
- Do not implement, modify, or prepare implementation changes for `002.006` or any later child specification.
- Do not expand the approved scope.
- Do not invent requirements, package data, package contents, quantities, selection behaviour, or business rules.
- Do not claim that files, tests, tracker entries, or verification were updated unless the action was actually completed.
- Do not commit or push changes unless separately and explicitly authorized.

## 2. Verify the Assignment and Dependencies First

Before editing files:

1. Read the approved `002.005` specification in full.
2. Read the Unit 002 parent specification and relevant repository instructions.
3. Inspect `docs/PROGRESS_TRACKER.md` and determine the current implementation state of 002.005 and its prerequisites.
4. Verify the approval and implementation status of dependency `001.008`.
5. Verify the status of related dependency `001.009`.
6. Inspect the existing promotional package listing, Package Details screen, package data, package identifiers, navigation, and existing state-management patterns.
7. Inspect the existing tests for promotional packages and related navigation.
8. Identify which approved requirements are independently implementable and which depend on missing or unapproved information.

Dependency context:

- `001.008` provides the existing promotional package listing and Package Details UI. Its implementation is approved but partially verified.
- `001.009` provides the static Cart Screen UI. It does not provide operational cart functionality.
- `002.006` is responsible for future operational cart state and interactions. It remains outside this assignment.

Do not treat unapproved or draft requirements as authoritative.

If an existing dependency has an unresolved issue, determine whether it actually blocks the affected 002.005 requirement. Continue with independently implementable requirements whenever safe.

## 3. Confirmed Implementation Decisions

Apply these decisions exactly.

### 3.1 Package Selection

- Package selection is available exclusively on the Package Details screen.
- Every package starts unselected.
- Selecting an unselected package changes its state to selected.
- Selecting an already selected package changes its state to unselected.
- The selected and unselected states must have visible UI feedback.
- Multiple different packages can remain selected simultaneously.
- Selecting one package must not automatically deselect another.
- Selection state must be retained when navigating between package detail screens during the same app session.
- Selection state must be cleared when the application restarts.
- Associate selection state with each package's existing stable ID.
- Do not maintain duplicate independent selection state inside individual Package Details screens.
- Package selection is temporary UI state only.
- Selecting a package must not add it to the cart or imply that a purchase has been initiated.
- Do not introduce an Add to Cart control.

### 3.2 Included-Product Expansion

- Expansion and collapse interactions belong on promotional package listing cards.
- Included-product information starts collapsed.
- Expanding a card displays its included products and their quantities.
- Collapsing a card hides the additional included-product information.
- Each listing card maintains an independent expansion state.
- Expanding or collapsing one card must not change another card's state.
- Expansion must not change package-selection state.
- Expansion must not modify package contents or included quantities.
- Expansion must not navigate to individual Product Details screens.
- Expansion state does not need to survive leaving and reopening the listing screen.
- Associate expansion state with the relevant existing package ID.

### 3.3 Package Contents and Data

- Use existing local/mock promotional package data.
- Reuse existing package IDs as stable identifiers.
- Package contents and included product quantities are fixed.
- Do not introduce individual included-product selection or customisation.
- Do not invent or modify package offerings.
- Existing prices and promotional labels are display data only.
- Do not calculate prices, discounts, promotional eligibility, or authoritative totals.
- Do not treat mock availability information as authoritative backend validation.

### 3.4 Cart Boundary

- Do not add packages to the cart.
- Do not create or modify cart lines.
- Do not implement cart quantity management.
- Do not implement cart removal or clearing.
- Do not implement shared operational cart state.
- Do not implement cart summary calculations.
- Do not introduce checkout, payment, order creation, or post-payment order management.
- Keep package-selection state separate from any existing or future cart state.

## 4. Architecture and UI

- Follow the approved MVVM and Provider architecture.
- Preserve the existing promotional package UI from 001.008.
- Extend existing listing cards and Package Details components rather than duplicating or redesigning them.
- Use existing design-system components, styles, spacing, typography, and interaction patterns.
- Manage package-selection state through an appropriate package-feature ChangeNotifier/ViewModel.
- Ensure the selection state holder remains available across Package Details navigation during the current app session.
- Manage listing-card expansion state independently from package-selection state.
- Keep expansion state local to the listing screen lifecycle.
- Reuse existing package models and components where appropriate.
- Avoid unnecessary dependencies, abstractions, repositories, or unrelated refactoring.
- Preserve existing navigation behaviour.
- Do not introduce backend or API dependencies.
- Do not introduce persistent storage for package-selection state.

## 5. Partial Implementation Rule

An unresolved technical issue must not automatically stop the entire assignment.

For each requirement:

1. Determine whether it is supported by the approved specification and existing project implementation.
2. If confirmed and independently implementable, implement it.
3. If it depends on missing or unapproved information, do not guess.
4. Skip only the affected functionality.
5. Record the requirement ID, missing information, dependency, and reason it is blocked.
6. Continue with other approved and independently implementable requirements whenever safe.

Do not mark skipped or blocked requirements as implemented or passed.

Stop the entire assignment only if a blocker prevents safe implementation of the remaining scope, an unresolved conflict cannot be resolved from approved materials, or proceeding would require an unauthorized scope change.

## 6. Requirements and Acceptance-Criteria Traceability

Use the approved 002.005 specification as the authoritative list of FRs and ACs.

At minimum, verify:

- Packages start unselected.
- A package can be selected and visibly displays its selected state.
- A selected package can be deselected.
- Multiple packages can remain independently selected.
- Selection survives navigation between Package Details screens during the same app session.
- Selection is not persisted across application restarts.
- Listing cards initially display collapsed included-product information.
- Expanding a listing card displays its included products and quantities.
- Collapsing a listing card hides the additional information.
- Expansion state is independent between listing cards.
- Expansion does not modify package-selection state.
- Package contents and included quantities remain fixed.
- Selection does not create or modify cart lines.
- Existing package information, prices, and navigation remain functional.
- No backend, checkout, payment, or out-of-scope cart functionality is introduced.
- Implementation follows the approved architecture and design-system rules.

For every acceptance criterion, record one of:

- **Passed** — with evidence.
- **Blocked** — with the exact reason and dependency.
- **Not applicable** — with an explanation supported by the specification.

Do not report a blocked or unverified criterion as passed.

## 7. Testing and Verification

- Add or update ViewModel tests for package selection and deselection.
- Test multiple independent package selections.
- Test that selecting one package does not deselect another.
- Test that package selection starts unselected.
- Test selection retention across Package Details navigation.
- Test that selection state is cleared when a new application session starts.
- Add or update widget tests for selected and unselected UI feedback.
- Test listing-card expansion and collapse.
- Test that included-product information is initially collapsed.
- Test that expansion displays the correct existing products and quantities.
- Test that expansion state is independent between cards.
- Test that expansion does not change selection state.
- Verify that package contents and quantities cannot be modified.
- Verify that no cart operations have been introduced.
- Verify existing promotional package regression behaviour.
- Run relevant Flutter/Dart tests and static analysis.
- Perform manual emulator/device verification when visible UI or platform behaviour changes.
- Record exact commands and actual results.
- If a command cannot run, record why. Do not claim it passed.

## 8. Progress Tracker

Update `docs/PROGRESS_TRACKER.md` only in accordance with the repository's workflow and the actual work completed.

- Record the correct status for 002.005.
- Do not mark 002.005 Completed unless all applicable mandatory criteria have passed and any blocked criteria are transparently recorded in accordance with the specification.
- Do not alter the status of other child specifications unless required by an explicitly approved workflow instruction.
- Do not claim the tracker was updated if it was not.
- Preserve the approved status of 002.005 as implementation-authorized until actual implementation and verification justify a status change.

## 9. Git and Change Control

- Do not commit or push.
- Do not discard, overwrite, or revert unrelated existing work.
- Inspect the working tree before and after implementation.
- Keep changes limited to 002.005 and necessary tests or documentation directly associated with it.
- Preserve existing uncommitted work, including any ongoing work on other authorized or previously implemented units.
- Report unexpected pre-existing changes rather than overwriting them.
- Do not modify 002.004 implementation or documentation as part of this assignment.

## 10. Stop and Clarification Conditions

Stop and request clarification when:

- A missing dependency prevents safe implementation of the remaining scope.
- Approved project materials conflict and the conflict cannot be resolved.
- A required package identifier, data field, or UI behaviour would have to be invented.
- The existing package UI cannot support an approved interaction without an unauthorized redesign.
- The existing architecture makes the approved implementation unsafe or incompatible.
- A requested change would expand the approved scope.

Where only one feature is affected, do not stop unrelated, independently implementable work.

## 11. Completion Report

At the end, provide a concise but complete report containing:

1. Assignment ID and title.
2. Implementation status.
3. Summary of implemented functionality.
4. Files created or modified.
5. Functional requirements addressed.
6. Acceptance criteria results, including evidence.
7. Tests and static-analysis commands with actual outcomes.
8. Manual verification performed.
9. Blocked or skipped functionality, with requirement IDs and exact reasons.
10. Dependency verification results, especially 001.008 and 001.009.
11. Progress tracker changes.
12. Confirmation that no API integration, cart operations, checkout, payment, authoritative pricing, inventory validation, or work on 002.006+ was introduced.
13. Any clarification needed before remaining blocked work can proceed.

Be truthful about incomplete work. Do not claim full completion if mandatory criteria remain blocked or unverified.

## 12. Final Execution Boundary

Implement and verify **002.005 — Promotional Package Selection State only**.

Do not begin, implement, or modify `002.006` or any subsequent child specification.

Do not commit or push.

Follow the approved specification, preserve existing project work, implement all safe and confirmed requirements, document isolated blockers, and provide the required completion report.