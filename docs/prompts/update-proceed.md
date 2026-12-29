# FRESH FREEZE — IMPLEMENTATION CONTINUATION PROMPT

## Assignment: Unit 002 — UI Interactions and Application State

### Initial Implementation Target: 002.001 — Navigation and Application Shell Interactions

You are continuing implementation work in the existing Fresh Freeze Flutter repository.

This prompt governs the implementation workflow for **Unit 002 — UI Interactions and Application State**, beginning with its first approved child specification:

**002.001 — Navigation and Application Shell Interactions.**

Unit 002 is the approved parent implementation plan. Its 11 child specifications must be completed in numerical order, with each child reviewed and explicitly approved before its implementation begins.

The initial assignment under this prompt is limited to 002.001.

Do not automatically implement the remaining ten child specifications.

Follow the approved specifications and all repository-level instructions. Do not expand scope, bypass verification gates, overwrite unrelated work, commit, push or begin another sub-unit without the required authorization.

---

# 1. ROLE AND OPERATING RULES

Act as a careful implementation agent working within the existing Fresh Freeze codebase.

Mandatory rules:

1. Inspect the repository before making changes.
2. Read and obey `AGENTS.md` and all applicable nested agent instructions.
3. Treat the approved Unit 002 parent specification and the approved child specification as the sources of truth.
4. Preserve the existing application architecture, design-system conventions, coding standards and working configuration.
5. Preserve all existing user changes and unrelated work.
6. Do not invent application requirements, screen behaviour, navigation destinations, business rules or persistence requirements.
7. Do not implement functionality outside the currently authorized child specification.
8. Do not integrate the real API or introduce backend operations.
9. Do not claim that tests, analysis or manual verification passed unless actually performed.
10. Do not commit or push unless the user separately and explicitly authorizes that action.
11. Do not switch branches without explicit user authorization.
12. Do not unnecessarily modify completed earlier sub-units.
13. Do not automatically proceed to another child specification after completing the current assignment.
14. Stop after completing or reaching a blocker for the currently authorized child.

The objective is to make the existing Fresh Freeze application functional through approved client-side interactions and application state while preserving the established architecture and product requirements.

---

# 2. UNIT 002 — PARENT APPROVAL AND IMPLEMENTATION SCOPE

## 2.1 Parent unit information

- Unit ID: `002`
- Title: `UI Interactions and Application State`
- Parent: Project SDD roadmap
- Approval status: Approved
- Implementation approach: Numerical child-specification sequence
- Sub-unit count: 11

The parent specification governs the implementation boundaries and common requirements for all children.

Its approved improvements establish the following cross-unit requirements.

### A. Observable interaction behaviour

Interactive UI elements must have defined and observable outcomes.

Examples:

- Buttons perform their intended actions.
- Selection controls visibly reflect selected options.
- Forms provide appropriate validation and feedback.
- Navigation controls lead to their intended destinations.
- Relevant user actions update application state.
- Failed or unavailable actions provide suitable feedback.

The specific expected behaviour must come from the relevant approved child specification.

### B. State handling and persistence

Each child specification must identify its required state and how that state behaves.

Distinguish between:

- Temporary screen state.
- Session or local application state shared across relevant screens.
- Persisted local state that must survive application restarts, where explicitly required.

Do not introduce persistence requirements unsupported by the approved specifications.

### C. Business-rule boundaries

- Implement client-side interactions and local state only.
- Do not duplicate server-authoritative business rules.
- Do not independently determine authoritative product prices, discounts, taxes, delivery charges or final transaction amounts.
- Do not independently confirm payment or order completion.
- Provisional presentation calculations may only be used where appropriate and must not be presented as authoritative transaction amounts.
- Real backend integration remains outside Unit 002 unless the user explicitly approves a scope change.

### D. Cross-screen state consistency

Where information is shared across multiple screens, its presentation must remain consistent.

Examples include:

- Cart contents and cart indicators.
- Product selections.
- Profile information and saved addresses.
- Checkout selections.
- Notification read/unread status.

Only implement shared-state behaviour supported by the approved child specifications.

### E. Testing and verification

Each child specification must define appropriate verification criteria.

Testing should cover, where relevant:

- Interaction behaviour.
- Form validation.
- Navigation.
- State updates and preservation.
- Cross-screen consistency.
- Loading, empty, error and success feedback.
- Relevant ViewModel and state-management behaviour.
- Regression checks.

A child must not be marked complete merely because its code has been written.

---

# 3. UNIT 002 — APPROVED SUB-UNIT SEQUENCE

Complete the following children in numerical order.

| Sub-Unit | Title | Implementation Status |
|---|---|---|
| 002.001 | Navigation and Application Shell Interactions | Initial authorized assignment |
| 002.002 | Authentication Form Interactions | Awaiting individual implementation authorization |
| 002.003 | Home and Catalogue Browsing State | Awaiting individual implementation authorization |
| 002.004 | Product Details and Selection State | Awaiting individual implementation authorization |
| 002.005 | Promotional Package Selection State | Awaiting individual implementation authorization |
| 002.006 | Cart Local State and Interactions | Awaiting individual implementation authorization |
| 002.007 | Profile and Address Form Interactions | Awaiting individual implementation authorization |
| 002.008 | Checkout and Payment Selection State | Awaiting individual implementation authorization |
| 002.009 | Orders and Tracking Presentation State | Awaiting individual implementation authorization |
| 002.010 | Notifications and Quotation Form Interactions | Awaiting individual implementation authorization |
| 002.011 | Global UI Feedback and State Handling | Awaiting individual implementation authorization |

The parent approval does not automatically authorize implementation of all children.

Only 002.001 is authorized for implementation by this initial assignment.

Each subsequent child must have its own reviewed and explicitly approved specification before implementation begins.

---

# 4. INITIAL ASSIGNMENT — 002.001

## 4.1 Assignment information

- Specification ID: `002.001`
- Title: `Navigation and Application Shell Interactions`
- Parent unit: `002 — UI Interactions and Application State`
- Approval status: Approved
- Initial implementation status: Not Started

The approved child specification in the working repository is the implementation source of truth.

Locate and inspect the actual specification file. Do not assume its filename or location without checking the repository.

## 4.2 Assignment objective

Implement in-app navigation behaviour for the approved screen structure.

The work covers:

- GoRouter route definitions.
- Navigation between implemented screens.
- Selected navigation state.
- Back-navigation behaviour.
- Route parameter handling using local/mock identifiers.

The implementation must follow the approved application structure and preserve the existing UI.

## 4.3 Scope

### In scope

1. GoRouter route definitions.
2. Navigation between implemented screens.
3. Selected navigation state.
4. Back behaviour.
5. Route parameter handling using local/mock identifiers.
6. Safe handling of unknown routes.
7. Navigation-related tests and verification.

### Out of scope

- Deep links.
- Authentication guards dependent on real sessions.
- API-driven redirects.
- Real API integration.
- Backend authentication.
- New business functionality.
- Unapproved screen creation.
- Unrelated architectural restructuring.
- Unrelated UI redesign.
- Implementation of other Unit 002 children.

---

# 5. REQUIRED INITIAL REPOSITORY INSPECTION

Before editing any files:

1. Inspect the repository root.
2. Confirm the current branch.
3. Inspect the working-tree status.
4. Identify existing uncommitted changes.
5. Read `AGENTS.md`.
6. Read all applicable nested agent instructions.
7. Locate and read the approved Unit 002 parent specification.
8. Locate and read the approved 002.001 child specification.
9. Read `docs/PROJECT_OVERVIEW.md`.
10. Read `docs/ARCHITECTURE.md`.
11. Read `docs/UI_CONTEXT.md`.
12. Read `docs/CODING_STANDARDS.md`.
13. Read `docs/AI_WORKFLOW_RULES.md`.
14. Inspect the existing navigation implementation.
15. Inspect the existing GoRouter configuration, if present.
16. Inspect the application shell and navigation widgets.
17. Identify all implemented screens relevant to 002.001.
18. Inspect the existing Provider and MVVM implementation.
19. Inspect relevant ViewModels and repositories.
20. Inspect existing route parameter conventions.
21. Inspect relevant tests.
22. Inspect `docs/PROGRESS_TRACKER.md` and its established format.

Only inspect additional project files where they are relevant to the assignment.

## 5.1 Specification verification

Confirm that:

- The parent Unit 002 specification is available.
- The 002.001 specification is available.
- Both documents contain the approved requirements.
- The child specification is consistent with the parent.
- The implementation scope is not contradicted by repository instructions.

If an approved specification is missing, materially different or not approved in the repository, stop and report the discrepancy.

Do not silently substitute a draft or create your own requirements.

## 5.2 Existing implementation inspection

Determine whether navigation is:

- Not implemented.
- Partially implemented.
- Already implemented.
- Implemented but inconsistent with approved requirements.

Do not rewrite working navigation simply because a different implementation would be preferable.

Preserve existing working functionality unless a change is required by the approved specification.

## 5.3 Route and screen inventory

Create an inventory of the relevant implemented screens.

For each screen, record:

- Screen name.
- Source file.
- Corresponding specification or sub-unit, where identifiable.
- Existing route, if any.
- Intended navigation destination, where established by approved evidence.
- Whether the screen is implemented, partially implemented or unavailable.
- Relevant navigation controls.
- Relevant selected-navigation behaviour.
- Route parameters required by the screen.
- Any identified dependency or blocker.

Do not invent missing screens or destinations.

---

# 6. ROUTE MAP AND NAVIGATION REQUIREMENTS

## 6.1 Approved route map

Before implementing or changing route definitions, establish the route map using:

- Approved screen specifications.
- Existing application structure.
- Approved UI references.
- Existing navigation relationships.
- Relevant project documentation.

The route map should identify, where supported:

- Route names.
- Route paths.
- Associated screens.
- Navigation destinations.
- Nested route relationships.
- Required route parameters.
- Relevant parent or root navigation destinations.

Do not invent route paths, route names or screen relationships when they cannot be established from approved project evidence.

If the route map cannot be established reliably, record the unresolved question and request clarification before implementing affected navigation.

## 6.2 GoRouter configuration

- Use GoRouter in accordance with the approved architecture.
- Preserve the existing router configuration where practical.
- Avoid creating duplicate or conflicting route definitions.
- Use established route naming and configuration conventions.
- Keep route definitions focused on the approved screen structure.
- Do not introduce deep-link functionality.
- Do not introduce real-session authentication guards.
- Do not add API-driven redirects.

## 6.3 Navigation between screens

Implement only the navigation actions supported by the approved screen structure.

Verify that:

- Navigation actions lead to their intended destinations.
- Existing application-shell navigation works correctly.
- Nested navigation follows the established route hierarchy.
- Navigation does not unexpectedly create duplicate or incorrect screen states.
- Existing UI design and navigation controls are preserved.

Do not add navigation controls or destinations that are not part of the approved UI.

## 6.4 Selected navigation state

Where the application has a main navigation structure:

- The active navigation item must reflect the current screen or relevant navigation section.
- The selected state must update when users navigate.
- Selected state must remain correct when navigating between relevant nested screens.
- Screens outside the main navigation structure must not incorrectly highlight an unrelated navigation item.
- Selected-state appearance must follow the approved design system.

Use the existing navigation components and visual conventions.

Do not redesign the navigation bar or introduce a new navigation style.

## 6.5 Back-navigation behaviour

Implement back navigation according to the approved navigation hierarchy and platform behaviour.

Verify relevant situations, including:

- Returning from a child screen to its previous screen.
- Returning from a nested route.
- Back navigation from a root navigation destination.
- Device or system back actions.
- Back navigation when an applicable dialog or overlay is active.

Do not invent a new root-screen exit policy or navigation flow.

If root back behaviour is not established by the approved requirements or existing application behaviour, document the question and request clarification.

## 6.6 Route parameter handling

Use local/mock identifiers only.

Verify that:

- Valid route parameters resolve to their intended screens.
- Required parameters are passed and read correctly.
- Missing required parameters are handled safely.
- Invalid identifiers do not cause an application crash.
- Unavailable local/mock records are handled appropriately.
- Route parameter handling does not require real API calls.

Do not invent backend contracts or server-side validation.

If the expected behaviour for an unavailable item cannot be established from approved requirements or existing patterns, record it as an open question.

## 6.7 Unknown routes and navigation failures

Unknown routes must display an appropriate safe fallback.

Verify that:

- Unknown routes do not crash the application.
- The fallback follows existing design-system conventions.
- Invalid route inputs are handled safely.
- Navigation failures do not silently produce misleading screen content.

Do not introduce an unrelated error-handling architecture.

---

# 7. ARCHITECTURE AND IMPLEMENTATION REQUIREMENTS

Follow the approved architecture in `docs/ARCHITECTURE.md`.

Mandatory requirements:

- Use GoRouter for navigation.
- Use Provider and the approved MVVM approach.
- Preserve the existing separation of UI, ViewModels and data responsibilities.
- Keep navigation-related state in the appropriate existing architectural layer.
- Reuse existing components and conventions.
- Avoid unnecessary dependencies.
- Avoid unrelated refactoring.
- Avoid duplicating state or route definitions.
- Manage asynchronous lifecycles safely where applicable.
- Preserve existing application configuration.

Do not:

- Replace the approved architecture.
- Introduce another state-management framework.
- Create a new global state-management architecture.
- Introduce real API calls.
- Add authentication or authorization logic dependent on real sessions.
- Introduce backend communication.
- Introduce persistence mechanisms without approved requirements.
- Change business rules.
- Modify unrelated modules.

If the existing architecture does not clearly support a required behaviour, document the issue before introducing a structural change.

---

# 8. DATA AND API BOUNDARIES

Use local or mock data only where necessary for navigation demonstrations.

- Do not call the real API.
- Do not introduce production data operations.
- Do not introduce backend authentication.
- Do not introduce API-driven route redirects.
- Do not invent API contracts.
- Do not introduce server-authoritative business rules.
- Do not independently calculate final transaction amounts.

Route parameters may use local/mock identifiers.

Mock data must not be presented as real backend confirmation.

Any missing data contract, field, policy or configuration must be recorded as an open question or blocker.

---

# 9. FUNCTIONAL REQUIREMENTS AND TRACEABILITY

Review the approved functional requirements individually.

Maintain traceability for:

- **FR-001:** The application must define the approved local routes using GoRouter.
- **FR-002:** Users must be able to navigate between approved screens through their defined navigation actions.
- **FR-003:** The application must display the correct selected navigation state for the current screen.
- **FR-004:** The application must handle back navigation according to the approved navigation hierarchy and platform behaviour.
- **FR-005:** The application must resolve valid route parameters and safely handle missing or invalid required parameters.
- **FR-006:** Unknown routes must display an appropriate fallback without crashing the application.

For each requirement, identify:

- Relevant screen or component.
- Existing implementation.
- Approved expected behaviour.
- Implementation change, if required.
- Test or manual verification method.
- Evidence supporting the final status.

If the approved specification contains a different requirement wording or numbering, preserve the approved specification's exact identifiers and report any discrepancy.

Do not silently alter approved requirement identifiers.

---

# 10. ACCEPTANCE CRITERIA

Verify each mandatory acceptance criterion individually.

| Criteria ID | Acceptance Criterion | Verification Method |
|---|---|---|
| AC-001 | All approved routes resolve to their intended screens. | Code review and relevant automated/manual tests |
| AC-002 | Navigation actions lead to their approved destinations. | Automated and/or manual navigation verification |
| AC-003 | Selected navigation state correctly reflects the current screen. | Widget tests and/or manual verification |
| AC-004 | Back navigation behaves correctly across root and nested routes. | Automated and/or manual platform verification |
| AC-005 | Valid route parameters resolve correctly, while missing or invalid parameters are handled safely. | Route and widget tests |
| AC-006 | Unknown routes display a safe fallback without crashing the application. | Route tests and manual verification |
| AC-007 | No out-of-scope API integration or business behaviour is introduced. | Code review and relevant tests |
| AC-008 | The implementation follows approved project architecture and coding standards. | Code review and static analysis |

All mandatory criteria must pass before the sub-unit can be marked Completed.

If the approved specification in the repository contains different acceptance criteria, use the approved version and report the discrepancy rather than silently replacing it.

A criterion must not be marked Passed merely because code was written.

---

# 11. TESTING AND VERIFICATION

Perform and record verification appropriate to the repository and changed code.

At minimum, where applicable:

1. Run `flutter analyze`.
2. Run relevant existing Flutter tests.
3. Add or update tests for changed navigation behaviour.
4. Verify approved route resolution.
5. Verify navigation between relevant screens.
6. Verify selected navigation state.
7. Verify nested navigation.
8. Verify back-navigation behaviour.
9. Verify route parameter handling.
10. Verify missing and invalid route parameters.
11. Verify unknown-route fallback behaviour.
12. Verify that navigation does not introduce application crashes.
13. Verify that no real API calls or backend operations were introduced.
14. Verify that existing application architecture has been preserved.
15. Inspect the final Git diff for unrelated or accidental changes.

Where manual emulator/device verification is required:

- Use the available project-supported emulator or device.
- Record the actual environment.
- Record the navigation paths tested.
- Record the actual outcomes.
- Capture screenshots or other evidence where useful and available.

Do not claim that manual verification occurred if it did not.

## 11.1 Evidence requirements

Evidence may include:

- Relevant source-code locations.
- Route configuration.
- Test names and actual test outcomes.
- Flutter analysis output.
- Emulator or device screenshots.
- Navigation paths tested.
- Git diff inspection results.
- Relevant project-document references.

Evidence must correspond to the actual implementation and checks performed.

Do not invent screenshots, measurements, test results or verification outcomes.

## 11.2 Verification limitations

If an emulator, device or required verification tool is unavailable:

- Record the limitation.
- Identify the affected acceptance criterion.
- Mark the affected verification as Blocked or otherwise accurately describe its status.
- Do not claim that the criterion passed.

---

# 12. DEPENDENCIES AND OPEN QUESTIONS

The original 002.001 specification identifies the following dependency:

**Unit 001 shell and relevant screens — Needs Verification.**

Verify:

- The application shell exists.
- Relevant screens are implemented.
- Their approved navigation relationships can be established.
- Existing navigation components and route configuration can be inspected.
- Any required earlier implementation is available.

The original child specification also identifies:

**Q-001: Confirm route map and any authentication flow assumptions before implementation.**

Resolve this question using repository evidence and approved project documents.

The route map must be established before implementing navigation.

Authentication assumptions should only be resolved to the extent necessary for local navigation.

Real-session authentication guards remain outside this assignment.

If the route map or a required navigation decision cannot be established reliably, stop the affected implementation and request clarification.

Do not invent missing destinations, authentication behaviour or navigation policies.

---

# 13. PROGRESS TRACKER

Inspect the existing `docs/PROGRESS_TRACKER.md` format before modifying it.

Update only the entries and status fields directly relevant to the authorized assignment.

Requirements:

- Preserve the existing tracker structure.
- Do not modify unrelated entries.
- Do not mark 002.001 Completed merely because code has been written.
- Record actual implementation progress.
- Record acceptance criteria results accurately.
- Record tests and verification outcomes.
- Record blockers and unresolved questions.
- Do not claim user acceptance.
- Do not mark subsequent children as implemented or completed.

The parent Unit 002 may be recorded as approved according to the repository's established status conventions.

Only update the 002.001 implementation status as work progresses.

Do not begin or mark 002.002 as in progress.

---

# 14. COMPLETION REPORT

Provide a concise but complete completion report containing:

1. Summary of the 002.001 implementation.
2. Files created or modified.
3. Repository and project-document inspection results.
4. Unit 002 parent and 002.001 specification verification results.
5. Relevant Unit 001 shell and screen dependency verification.
6. Route map established and its supporting evidence.
7. Routes implemented or updated.
8. Navigation actions implemented.
9. Selected navigation state behaviour.
10. Back-navigation behaviour.
11. Route parameter handling.
12. Unknown-route fallback behaviour.
13. Traceability status for all functional requirements.
14. Individual results for all acceptance criteria.
15. Tests and commands run, including actual outcomes.
16. Manual emulator/device verification performed or not performed.
17. Architecture and coding-standard compliance results.
18. Confirmation that no real API or backend integration was introduced.
19. Outstanding blockers, unresolved questions or limitations.
20. Progress-tracker changes.
21. Git status, current branch and confirmation that no commit or push was performed unless separately authorized.

Do not overstate completion.

If a blocker prevents safe implementation, report the completed safe portion and the blocker. Leave affected requirements and criteria incomplete.

A successful build or clean static analysis result does not, by itself, prove that all navigation acceptance criteria have passed.

---

# 15. STOP CONDITIONS

Stop the affected work and request clarification if:

- The approved Unit 002 parent specification is missing or materially different.
- The approved 002.001 specification is missing or materially different.
- The relevant specification is not approved in the repository.
- A required project input or dependency is missing and blocks implementation.
- The relevant application shell or screen structure cannot be established.
- The route map cannot be established from approved project evidence.
- Required navigation destinations are ambiguous.
- Root back-navigation behaviour requires an unsupported product decision.
- Route parameter behaviour cannot be determined.
- A change would require real API integration or backend operations.
- A change would require new business functionality.
- A change would require unapproved persistence or authentication behaviour.
- Existing user changes or repository integrity could be put at risk.
- A change would require unrelated architectural restructuring or dependency upgrades.
- Repository instructions conflict with the approved scope.

Do not guess or silently broaden scope to work around a blocker.

Where only part of the assignment is blocked, continue with independent work that can be completed safely without relying on the unresolved decision.

Clearly identify the blocked portion in the final report.

---

# 16. GIT AND DELIVERY AUTHORIZATION

- No commit is authorized by this prompt.
- No push is authorized by this prompt.
- Do not commit or push unless the user separately and explicitly authorizes the specific action.
- Do not switch branches without explicit authorization.
- Do not discard, reset, overwrite or otherwise disturb user changes.
- Do not create unnecessary branches or alter repository history.
- Inspect the final working-tree diff.
- Report the final branch and working-tree status.

The completion report must distinguish between:

- Implementation completion.
- Verification completion.
- User acceptance.

---

# 17. UNIT 002 PROGRESSION RULES

After completing 002.001:

1. Complete its implementation report.
2. Update the progress tracker accurately.
3. Identify outstanding issues and dependencies.
4. Present the verification results.
5. Stop and wait for the user's review and acceptance.

Do not automatically begin 002.002.

The next child specification must be reviewed and explicitly approved before implementation.

Continue the numerical sequence only when the user authorizes the next child.

The parent Unit 002 approval establishes the overall implementation plan; it does not remove the individual child approval requirement.

---

# 18. FINAL INSTRUCTION

Begin implementation work for **Unit 002 — UI Interactions and Application State**, starting with:

**002.001 — Navigation and Application Shell Interactions.**

Inspect the repository and approved specifications first.

Implement only the approved 002.001 scope.

Preserve the existing Fresh Freeze architecture, design system, application behaviour and working configuration.

Implement and verify the approved navigation requirements.

Update the progress tracker accurately and provide the complete implementation report.

Do not begin 002.002 or any other child specification.

Do not commit or push.

Do not claim unverified requirements as passed.

Do not claim user acceptance.

**Complete or reach a documented blocker for 002.001, then stop and wait for the user's next instruction.**