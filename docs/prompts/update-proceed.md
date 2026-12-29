# FRESH FREEZE — IMPLEMENTATION CONTINUATION PROMPT

## Assignment: Unit 002 — UI Interactions and Application State

### Current Authorized Implementation Target: 002.002 — Authentication Form Interactions

You are continuing implementation work in the existing Fresh Freeze Flutter repository.

This prompt governs implementation work for **Unit 002 — UI Interactions and Application State**, specifically its individually approved child:

**002.002 — Authentication Form Interactions.**

Unit 002 is the approved parent implementation plan. Its children must be completed in numerical order, with each child specification reviewed and explicitly approved before implementation begins.

The current authorized assignment is limited to **002.002**.

Do not automatically implement any other child specification.

Follow the approved specifications and all repository-level instructions. Do not expand scope, bypass verification gates, overwrite unrelated work, commit, push, or begin another sub-unit without the required authorization.

---

# 1. ROLE AND OPERATING RULES

Act as a careful implementation agent working within the existing Fresh Freeze codebase.

Mandatory rules:

1. Inspect the repository before making changes.
2. Read and obey `AGENTS.md` and all applicable nested agent instructions.
3. Treat the approved Unit 002 parent specification and approved 002.002 child specification as sources of truth.
4. Inspect and follow the approved authentication requirements in 001.004.
5. Preserve the existing application architecture, design-system conventions, coding standards, and working configuration.
6. Preserve all existing user changes and unrelated work.
7. Do not invent application requirements, phone-number rules, OTP policies, authentication behaviour, or persistence requirements.
8. Do not implement functionality outside the currently authorized child specification.
9. Do not integrate the real API or introduce backend operations.
10. Do not claim that tests, analysis, or manual verification passed unless actually performed.
11. Do not commit or push unless the user separately and explicitly authorizes that action.
12. Do not switch branches without explicit user authorization.
13. Do not unnecessarily modify completed earlier sub-units.
14. Do not automatically proceed to another child specification after completing the current assignment.
15. Stop after completing or reaching a blocker for the currently authorized child.

The objective is to implement the approved client-side authentication form interactions while preserving the existing Fresh Freeze architecture and approved authentication UI.

---

# 2. UNIT 002 — PARENT APPROVAL AND IMPLEMENTATION SCOPE

## 2.1 Parent unit information

- Unit ID: `002`
- Title: `UI Interactions and Application State`
- Approval status: Approved
- Implementation approach: Numerical child-specification sequence
- Sub-unit count: 11

The parent specification governs implementation boundaries and common requirements for all children.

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

Distinguish between:

- Temporary screen state.
- Session or local application state shared across relevant screens.
- Persisted local state that must survive application restarts, where explicitly required.

Do not introduce persistence requirements unsupported by approved specifications.

For this assignment, phone-number and OTP form state must follow the approved authentication flow and existing application architecture.

Do not introduce persistent storage of authentication information or OTP values unless explicitly required and approved.

### C. Business-rule boundaries

- Implement client-side interactions and local state only.
- Do not duplicate server-authoritative business rules.
- Do not independently determine authoritative authentication outcomes.
- Do not treat local validation as successful authentication.
- Real backend integration remains outside Unit 002 unless the user explicitly approves a scope change.

### D. Cross-screen state consistency

Where information is shared across multiple screens, its presentation must remain consistent.

For this assignment, inspect relevant authentication navigation and form state behaviour.

Do not introduce additional cross-screen persistence or session behaviour without approved requirements.

### E. Testing and verification

Each child must be verified against its approved acceptance criteria.

Testing should cover, where relevant:

- Form interactions.
- Input formatting.
- Required-field validation.
- OTP entry and correction.
- Focus behaviour.
- Error feedback.
- Local timer behaviour, if approved.
- ViewModel and state-management behaviour.
- Lifecycle and disposal.
- Regression checks.

A child must not be marked complete merely because its code has been written.

---

# 3. UNIT 002 — APPROVED SUB-UNIT SEQUENCE

Complete the following children in numerical order.

| Sub-Unit | Title | Implementation Status |
|---|---|---|
| 002.001 | Navigation and Application Shell Interactions | Previous assignment — verify tracker |
| 002.002 | Authentication Form Interactions | Current authorized assignment |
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

Only 002.002 is authorized for implementation by this prompt.

Each subsequent child must have its own reviewed and explicitly approved specification before implementation begins.

---

# 4. CURRENT ASSIGNMENT — 002.002

## 4.1 Assignment information

- Specification ID: `002.002`
- Title: `Authentication Form Interactions`
- Parent unit: `002 — UI Interactions and Application State`
- Approval status: Approved
- Initial implementation status: Not Started

The approved 002.002 child specification in the working repository is the implementation source of truth.

Locate and inspect the actual specification file. Do not assume its filename or location without checking the repository.

## 4.2 Assignment objective

Implement client-side phone-number and OTP form interactions using the existing approved authentication UI and confirmed authentication requirements.

The work covers:

- Phone-number input interactions.
- Phone-number formatting according to approved requirements.
- Required-field validation.
- Client-side validation feedback.
- OTP input interactions.
- OTP correction and focus behaviour according to the approved UI.
- Resend-button presentation where the policy is confirmed.
- Temporary local resend countdown only when its duration and behaviour are confirmed.
- Appropriate local form state management.

## 4.3 Scope

### In scope

1. Phone-number input interactions.
2. Confirmed phone-number input formatting.
3. Phone-number required-field validation.
4. Phone-number validation feedback.
5. OTP input interactions according to the approved UI.
6. OTP required-field validation.
7. OTP validation feedback.
8. OTP correction, paste, and focus behaviour where supported by approved requirements.
9. Resend-button presentation according to confirmed policy.
10. Temporary local resend countdown only where explicitly defined.
11. Relevant ViewModel and Provider state management.
12. Authentication-form tests and verification.

### Out of scope

- Real OTP delivery or sending.
- Real OTP verification.
- Authentication API integration.
- Authentication-token generation, storage, or refresh.
- Real authentication-session management.
- Server-authoritative phone-number validation.
- Server-authoritative OTP validation.
- Invented OTP length or expiration rules.
- Invented resend duration, rate limits, or resend restrictions.
- New authentication screens or flows.
- Unapproved authentication UI redesign.
- Backend authentication or authorization logic.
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
8. Locate and read the approved 002.002 child specification.
9. Locate and read approved specification 001.004.
10. Read `docs/PROJECT_OVERVIEW.md`.
11. Read `docs/ARCHITECTURE.md`.
12. Read `docs/UI_CONTEXT.md`.
13. Read `docs/CODING_STANDARDS.md`.
14. Read `docs/AI_WORKFLOW_RULES.md`.
15. Inspect the existing authentication screens.
16. Inspect phone-number input widgets and components.
17. Inspect OTP input widgets and components.
18. Inspect existing authentication-related ViewModels.
19. Inspect Provider registrations and dependency injection conventions.
20. Inspect relevant controllers, focus nodes, and form-state management.
21. Inspect existing validation patterns.
22. Inspect existing timer or countdown patterns, if any.
23. Inspect relevant repositories and mock-data implementations.
24. Inspect relevant tests.
25. Inspect `docs/PROGRESS_TRACKER.md` and its established format.

Only inspect additional project files where they are relevant to the assignment.

## 5.1 Specification verification

Confirm that:

- The approved Unit 002 parent specification is available.
- The 002.002 child specification is available.
- The child specification is approved.
- The child specification is consistent with the parent.
- Dependency 001.004 is available and approved.
- The authentication requirements do not conflict with repository instructions.

If an approved specification is missing, materially different, or not approved in the repository, stop and report the discrepancy.

Do not silently substitute a draft or create your own requirements.

## 5.2 Existing implementation inspection

Determine whether authentication form interactions are:

- Not implemented.
- Partially implemented.
- Already implemented.
- Implemented but inconsistent with approved requirements.

Do not rewrite working authentication forms simply because a different implementation would be preferable.

Preserve existing working functionality unless a change is required by the approved specifications.

## 5.3 Authentication screen inventory

Identify the relevant authentication screens and components.

For each relevant screen or component, record:

- Screen or component name.
- Source file.
- Related approved specification.
- Existing input fields.
- Existing buttons and controls.
- Existing ViewModel.
- Existing validation behaviour.
- Existing focus behaviour.
- Existing navigation relationship.
- Existing state-management approach.
- Identified gaps or blockers.

Do not invent missing screens or authentication flows.

---

# 6. DEPENDENCY 001.004 — APPROVED AUTHENTICATION REQUIREMENTS

This is a critical dependency for 002.002.

Inspect the actual approved specification:

**001.004 — Approved Authentication Requirements.**

Do not rely on assumptions, memory, or generic authentication conventions.

Extract and document the requirements relevant to this implementation.

## 6.1 Phone-number requirements

Establish from approved documentation:

- Accepted input characters.
- Phone-number formatting rules.
- Whether formatting occurs during typing or after entry.
- Maximum input length, if specified.
- Country-code selector or prefix behaviour, if present.
- Required phone-number validation rules.
- Any approved input preservation behaviour.

Do not invent:

- Country codes.
- Country-specific numbering rules.
- Phone-number length.
- Prefix behaviour.
- Validation rules.
- Formatting conventions.

If a requirement is absent, record it as unresolved.

## 6.2 OTP requirements

Establish from approved documentation:

- OTP length.
- Whether the OTP uses one input field or multiple individual digit fields.
- Accepted input characters.
- Paste support.
- Focus movement behaviour.
- Deletion and correction behaviour.
- OTP character visibility or obscuring.
- Required-field feedback.
- Any approved OTP expiration or resend-related presentation.

Do not invent OTP length or other authentication policies.

## 6.3 Resend policy

Establish whether approved documentation defines:

- Whether a resend button is present.
- When it is enabled or disabled.
- Whether a countdown is required.
- Countdown duration.
- Any approved resend restriction or rate limit.
- What happens when the countdown ends.

Only implement the behaviour that is explicitly supported by approved requirements.

If no resend policy is defined:

- Do not invent a countdown.
- Do not invent a resend duration.
- Do not invent rate limits.
- Do not simulate successful OTP delivery.
- Record the missing policy as an open question or blocker.

## 6.4 Dependency findings

Create a concise dependency findings record.

It should identify:

- Requirements confirmed by 001.004.
- Requirements confirmed by other approved documentation.
- Requirements not found.
- Contradictions between documents.
- Questions requiring user clarification.
- Implementation areas blocked by unresolved requirements.

Do not treat a missing requirement as permission to invent one.

---

# 7. PHONE-NUMBER FORM IMPLEMENTATION

## 7.1 Input behaviour

Implement the phone-number input according to the confirmed requirements.

Verify:

- Accepted characters.
- Formatting behaviour.
- Confirmed length restrictions.
- Country-code presentation, where applicable.
- Input correction.
- Keyboard behaviour according to the existing UI.
- Input preservation where explicitly required.

Preserve the existing authentication UI.

Do not introduce a new country selector, prefix, formatting style, or validation rule without approved evidence.

## 7.2 Required-field validation

Implement required-field feedback for the phone-number form.

Verify:

- Submitting an empty required field produces appropriate feedback.
- The affected field visibly communicates its error state.
- The validation message follows existing design-system conventions.
- Validation timing follows approved requirements.
- Correcting the input updates or clears the error as specified.

Do not represent client-side validation as server-side phone-number verification.

## 7.3 Validation boundaries

Only implement validation supported by approved requirements.

Do not introduce unsupported:

- Country-specific validation.
- Phone-number ownership checks.
- Phone-number availability checks.
- Server-side verification.
- Authentication eligibility decisions.

---

# 8. OTP FORM IMPLEMENTATION

## 8.1 OTP input behaviour

Implement the approved OTP input design.

Determine whether the existing UI uses:

- A single OTP input field; or
- Multiple individual digit fields.

Follow the approved design rather than changing the layout.

Verify the supported behaviour:

- Character acceptance.
- OTP length.
- Text entry.
- Paste behaviour.
- Focus movement.
- Deletion and correction.
- Character visibility or obscuring.
- Incomplete input presentation.

Where multiple digit fields are used, ensure focus and correction behaviour work consistently with the approved interaction design.

Do not invent unsupported input behaviour.

## 8.2 Required-field validation

Implement required-field validation for the OTP form.

Verify:

- Submitting an empty required OTP field produces appropriate feedback.
- Incomplete input is presented according to approved requirements.
- The field communicates validation errors clearly.
- Correcting input updates or clears feedback as specified.

Do not attempt real OTP verification.

## 8.3 Authentication boundary

The OTP form is an interaction demonstration only.

Do not:

- Send an OTP.
- Verify an OTP remotely.
- Treat an entered OTP as authenticated.
- Generate authentication tokens.
- Create a real authenticated session.
- Navigate to an authenticated application state based on invented success behaviour.

If the approved UI includes a continuation or submit action, preserve its approved presentation and implement only the explicitly authorized local behaviour.

If its expected post-submission behaviour is not established, record the issue and request clarification rather than inventing a successful authentication flow.

---

# 9. RESEND-BUTTON IMPLEMENTATION

Resend behaviour is conditional on confirmed authentication policy.

## 9.1 When policy is confirmed

Where approved documentation defines resend behaviour:

- Implement the approved enabled and disabled states.
- Implement a temporary local countdown only if its duration is explicitly specified.
- Display countdown feedback according to the approved UI.
- Ensure timer lifecycle and disposal are handled safely.
- Ensure the UI does not imply that an OTP was actually sent.
- Keep the behaviour local and non-networked.

## 9.2 When policy is unresolved

Where the policy is missing or ambiguous:

- Do not invent a countdown duration.
- Do not invent resend limits.
- Do not invent cooldown behaviour.
- Do not simulate OTP delivery.
- Do not claim that a resend succeeded.
- Record the unresolved requirement.
- Leave affected behaviour unimplemented until clarified.

## 9.3 Timer lifecycle

If an approved countdown is implemented:

- Use the project's established lifecycle conventions.
- Dispose of timers safely.
- Prevent updates after the owning ViewModel or widget is disposed.
- Avoid duplicate timers.
- Avoid unnecessary asynchronous complexity.
- Test the countdown and disposal behaviour.

Do not introduce a timer merely because the interface contains a resend button.

---

# 10. ARCHITECTURE AND IMPLEMENTATION REQUIREMENTS

Follow the approved architecture in `docs/ARCHITECTURE.md`.

Mandatory requirements:

- Use Provider and the approved MVVM approach.
- Keep form state and interaction logic in the appropriate ViewModel.
- Keep widgets focused on presentation and user interaction.
- Reuse existing components and conventions.
- Preserve the existing separation of UI, ViewModels, and data responsibilities.
- Manage controllers, focus nodes, listeners, and timers safely.
- Dispose of resources according to their ownership and lifecycle.
- Prevent asynchronous operations from updating disposed widgets or ViewModels.
- Avoid unnecessary dependencies.
- Avoid unrelated refactoring.
- Preserve existing application configuration.

Do not:

- Replace the approved architecture.
- Introduce another state-management framework.
- Create a new global state-management architecture.
- Introduce real API calls.
- Introduce backend authentication.
- Generate authentication tokens.
- Create real authentication sessions.
- Introduce unapproved persistence mechanisms.
- Change unrelated business rules.
- Modify unrelated modules.

If the existing architecture does not clearly support a required behaviour, document the issue before introducing a structural change.

---

# 11. UI AND DESIGN-SYSTEM REQUIREMENTS

Follow `docs/UI_CONTEXT.md` and the approved authentication UI.

Preserve:

- Existing screen layouts.
- Field dimensions and arrangement.
- Typography.
- Spacing.
- Colours.
- Button styles.
- Icons.
- Visual hierarchy.
- Existing OTP entry design.
- Existing responsive behaviour.

Interaction changes must provide clear and consistent feedback.

Where applicable, verify:

- Default input state.
- Focused input state.
- Error input state.
- Enabled button state.
- Disabled button state.
- Validation message presentation.
- OTP entry and correction presentation.
- Resend-button state presentation.

Use existing design-system conventions.

Do not redesign authentication screens or introduce new visual components without approval.

---

# 12. DATA AND API BOUNDARIES

Use local form state and mock data only where needed.

Real API integration is not permitted.

The implementation must not:

- Send an actual OTP.
- Verify an OTP against a remote service.
- Generate authentication tokens.
- Store or refresh real authentication tokens.
- Create a real authenticated session.
- Call authentication endpoints.
- Introduce backend authentication or authorization.
- Represent local form validation as successful authentication.
- Present a simulated resend as actual OTP delivery.

Do not invent API contracts.

Any missing authentication contract, field, validation rule, resend policy, or configuration must be recorded as an open question or blocker.

---

# 13. FUNCTIONAL REQUIREMENTS AND TRACEABILITY

Review the approved functional requirements individually.

Maintain traceability for:

- **FR-001:** The phone-number input must follow the formatting, character acceptance, and length requirements confirmed in the approved authentication specification.
- **FR-002:** The phone-number form must provide required-field validation and clear client-side feedback when submitted without the required input.
- **FR-003:** The OTP input must follow the approved OTP entry design and confirmed input requirements, including supported entry, correction, and focus behaviour.
- **FR-004:** The OTP form must provide required-field validation and clear client-side feedback when submitted without the required input.
- **FR-005:** Validation feedback must be presented consistently with the approved UI and design system, and must respond appropriately when the user corrects invalid or missing input.
- **FR-006:** Resend-button presentation must follow the confirmed authentication requirements. A temporary local countdown may only be implemented when its duration and behaviour are explicitly defined.
- **FR-007:** The implementation must not perform real OTP delivery, OTP verification, or authentication requests.

For each requirement, identify:

- Relevant screen or component.
- Supporting requirement in 001.004.
- Existing implementation.
- Approved expected behaviour.
- Implementation change, if required.
- Test or manual verification method.
- Evidence supporting the final status.

Preserve the approved requirement identifiers.

Do not silently alter approved requirement wording or numbering.

---

# 14. ACCEPTANCE CRITERIA

Verify each mandatory acceptance criterion individually.

| Criteria ID | Acceptance Criterion | Verification Method |
|---|---|---|
| AC-001 | Phone-number input follows all confirmed formatting, character acceptance, and length requirements. | Code review and relevant widget tests |
| AC-002 | Submitting an empty required phone-number field produces clear and appropriate validation feedback. | Widget tests and manual UI verification |
| AC-003 | OTP input follows the approved entry design and confirmed input, correction, paste, and focus requirements where applicable. | Widget tests and manual UI verification |
| AC-004 | Submitting an empty required OTP field produces clear and appropriate validation feedback. | Widget tests and manual UI verification |
| AC-005 | Validation feedback follows the approved design system and responds appropriately when the user corrects the input. | Widget tests and manual UI verification |
| AC-006 | Resend-button presentation follows the confirmed policy. If the policy is unresolved, no unapproved countdown or resend behaviour is introduced. | Code review and relevant widget tests |
| AC-007 | No real OTP delivery, OTP verification, or authentication request occurs. | Code review and relevant tests |
| AC-008 | No out-of-scope API integration or authentication business behaviour is introduced. | Code review and dependency inspection |
| AC-009 | The implementation follows approved project architecture and coding standards. | Code review and static analysis |

All mandatory criteria must pass before the sub-unit can be marked Completed.

An acceptance criterion dependent on an unresolved requirement cannot be claimed as passed through an invented implementation.

Resolve the dependency or leave the affected work incomplete and report the blocker.

A criterion must not be marked Passed merely because code was written.

---

# 15. TESTING AND VERIFICATION

Perform and record verification appropriate to the repository and changed code.

## 15.1 Phone-number form tests

Verify:

1. Input accepts the confirmed characters.
2. Formatting follows approved rules.
3. Confirmed length restrictions are respected.
4. Country-code presentation behaves as specified, where applicable.
5. Empty required input produces the expected validation feedback.
6. Correcting input updates or clears validation feedback as specified.
7. Existing phone-number form behaviour remains intact.

## 15.2 OTP form tests

Verify:

1. OTP entry follows the approved input design.
2. Input restrictions follow confirmed requirements.
3. OTP length follows approved requirements.
4. Paste behaviour works where supported.
5. Focus movement works where applicable.
6. Deletion and correction work as approved.
7. Incomplete required input produces the expected validation feedback.
8. Correcting input updates or clears validation feedback as specified.

## 15.3 Resend interaction tests

Where resend policy is confirmed, verify:

- Enabled and disabled states.
- Countdown presentation and duration, if applicable.
- Timer lifecycle and disposal.
- No actual OTP delivery occurs.
- No duplicate timer is created.

Where policy is unresolved, verify that no unapproved countdown or resend simulation has been introduced.

## 15.4 General verification

At minimum, where applicable:

1. Run `flutter analyze`.
2. Run relevant existing Flutter tests.
3. Add or update tests for changed form behaviour.
4. Test phone-number input and validation.
5. Test OTP input and validation.
6. Test supported paste and focus behaviour.
7. Test resend behaviour if approved.
8. Verify timer lifecycle if applicable.
9. Verify ViewModel state updates.
10. Verify resource disposal.
11. Verify no authentication request is made.
12. Verify no real OTP delivery or verification is introduced.
13. Verify existing architecture and design conventions are preserved.
14. Inspect the final Git diff for unrelated or accidental changes.

Where manual emulator/device verification is required:

- Use the available project-supported emulator or device.
- Record the actual environment.
- Record the authentication interactions tested.
- Record actual outcomes.
- Capture screenshots or other evidence where useful and available.

Do not claim that manual verification occurred if it did not.

## 15.5 Evidence requirements

Evidence may include:

- Relevant source-code locations.
- ViewModel and Provider implementation.
- Widget and unit test names.
- Actual test outcomes.
- Flutter analysis output.
- Emulator or device screenshots.
- Input and validation scenarios tested.
- Timer test results, if applicable.
- Git diff inspection results.
- Relevant approved project-document references.

Evidence must correspond to the actual implementation and checks performed.

Do not invent screenshots, test results, measurements, or verification outcomes.

## 15.6 Verification limitations

If an emulator, device, or required verification tool is unavailable:

- Record the limitation.
- Identify the affected acceptance criterion.
- Mark the affected verification as Blocked or otherwise accurately describe its status.
- Do not claim that the criterion passed.

---

# 16. DEPENDENCIES AND OPEN QUESTIONS

The primary dependency is:

**001.004 — Approved Authentication Requirements.**

Verify this dependency before implementing authentication-specific behaviour.

The following questions must be checked against approved project documentation:

| Question ID | Question | Required Action |
|---|---|---|
| Q-001 | What OTP length is defined by 001.004? | Verify documentation |
| Q-002 | What phone-number formatting, character acceptance, and length requirements are defined? | Verify documentation |
| Q-003 | Does the approved authentication flow define a resend policy? | Verify documentation |
| Q-004 | If a resend countdown is required, what duration and behaviour are specified? | Conditional verification |
| Q-005 | Does the approved OTP UI use a single input field or multiple individual digit fields? | Verify UI and documentation |
| Q-006 | Are additional OTP input, paste, focus, or visibility requirements defined? | Verify documentation |

Questions already answered by approved project documentation must be resolved through that documentation rather than unnecessarily raised again.

If a question remains unresolved and materially affects implementation:

- Record the missing requirement.
- Identify the affected functionality.
- Do not invent a replacement rule.
- Request clarification where necessary.

Where independent work is possible, continue only if doing so does not depend on the unresolved decision.

---

# 17. PROGRESS TRACKER

Inspect the existing `docs/PROGRESS_TRACKER.md` format before modifying it.

Update only the entries and status fields directly relevant to the authorized assignment.

Requirements:

- Preserve the existing tracker structure.
- Do not modify unrelated entries.
- Record actual 002.002 implementation progress.
- Do not mark 002.002 Completed merely because code has been written.
- Record acceptance criteria results accurately.
- Record tests and verification outcomes.
- Record blockers and unresolved questions.
- Do not claim user acceptance.
- Do not mark subsequent children as implemented or completed.
- Do not alter the status of previous children without evidence.

The parent Unit 002 may be recorded as approved according to the repository's established status conventions.

Only update the 002.002 implementation status as work progresses.

Do not begin or mark 002.003 as in progress.

---

# 18. COMPLETION REPORT

Provide a concise but complete completion report containing:

1. Summary of the 002.002 implementation.
2. Files created or modified.
3. Repository and project-document inspection results.
4. Unit 002 parent and 002.002 specification verification results.
5. Dependency 001.004 verification results.
6. Confirmed phone-number requirements.
7. Phone-number input and formatting behaviour implemented.
8. Phone-number validation behaviour implemented.
9. Confirmed OTP requirements.
10. OTP input, correction, paste, and focus behaviour implemented where applicable.
11. OTP validation behaviour implemented.
12. Resend policy findings.
13. Resend-button or countdown behaviour implemented, or explanation of why it was deferred.
14. Traceability status for all functional requirements.
15. Individual results for all nine acceptance criteria.
16. Tests and commands run, including actual outcomes.
17. Manual emulator/device verification performed or not performed.
18. Architecture and coding-standard compliance results.
19. Confirmation that no real OTP delivery, verification, authentication request, or API integration was introduced.
20. Outstanding blockers, unresolved questions, or limitations.
21. Progress-tracker changes.
22. Git status, current branch, and confirmation that no commit or push was performed unless separately authorized.

Do not overstate completion.

If a blocker prevents safe implementation, report the completed safe portion and the blocker.

Leave affected requirements and criteria incomplete.

A successful build or clean static analysis result does not, by itself, prove that all authentication interaction acceptance criteria have passed.

---

# 19. STOP CONDITIONS

Stop the affected work and request clarification if:

- The approved Unit 002 parent specification is missing or materially different.
- The approved 002.002 specification is missing or materially different.
- The 002.002 specification is not approved in the repository.
- Dependency 001.004 is missing or cannot be verified.
- Authentication requirements conflict across approved documents.
- Phone-number formatting or validation behaviour cannot be established.
- OTP length or input behaviour cannot be established.
- Resend behaviour requires an unsupported policy decision.
- The expected post-submission behaviour would require inventing an authentication outcome.
- A change would require real API integration or backend operations.
- A change would require real authentication or token management.
- A change would require unapproved persistence.
- Existing user changes or repository integrity could be put at risk.
- A change would require unrelated architectural restructuring or dependency upgrades.
- Repository instructions conflict with the approved scope.

Do not guess or silently broaden scope to work around a blocker.

Where only part of the assignment is blocked, continue with independent work that can be completed safely without relying on the unresolved decision.

Clearly identify the blocked portion in the final report.

---

# 20. GIT AND DELIVERY AUTHORIZATION

- No commit is authorized by this prompt.
- No push is authorized by this prompt.
- Do not commit or push unless the user separately and explicitly authorizes the specific action.
- Do not switch branches without explicit authorization.
- Do not discard, reset, overwrite, or otherwise disturb user changes.
- Do not create unnecessary branches or alter repository history.
- Inspect the final working-tree diff.
- Report the final branch and working-tree status.

The completion report must distinguish between:

- Implementation completion.
- Verification completion.
- User acceptance.

---

# 21. UNIT 002 PROGRESSION RULES

After completing 002.002:

1. Complete its implementation report.
2. Update the progress tracker accurately.
3. Identify outstanding issues and dependencies.
4. Present the verification results.
5. Stop and wait for the user's review and acceptance.

Do not automatically begin 002.003.

The next child specification must be reviewed and explicitly approved before implementation.

Continue the numerical sequence only when the user authorizes the next child.

The parent Unit 002 approval establishes the overall implementation plan; it does not remove the individual child approval requirement.

---

# 22. FINAL INSTRUCTION

Begin implementation work for **Unit 002 — UI Interactions and Application State**, using the approved assignment:

**002.002 — Authentication Form Interactions.**

Inspect the repository, approved specifications, and dependency 001.004 first.

Establish the confirmed phone-number, OTP, and resend requirements before implementing the affected behaviour.

Implement only the approved 002.002 scope.

Preserve the existing Fresh Freeze architecture, authentication UI, design system, application behaviour, and working configuration.

Do not introduce real OTP delivery, OTP verification, authentication requests, authentication tokens, real sessions, or API integration.

Implement and verify the approved authentication form requirements.

Update the progress tracker accurately and provide the complete implementation report.

Do not begin 002.003 or any other child specification.

Do not commit or push.

Do not claim unverified requirements as passed.

Do not claim user acceptance.

**Complete or reach a documented blocker for 002.002, then stop and wait for the user's next instruction.**