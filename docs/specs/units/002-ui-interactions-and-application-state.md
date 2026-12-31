# Unit 002 — UI Interactions and Application State

## 1. Unit Information

| Field | Details |
|---|---|
| Unit ID | 002 |
| Title | UI Interactions and Application State |
| Status | Approved |
| Approval Status | Approved |
| Parent | Project SDD roadmap |
| Sub-unit count | 11 |

## 2. Purpose

Make the completed UI behave coherently through client-side interactions, form behaviour, navigation, ViewModels and local state, without integrating the real API.

This unit focuses on making the existing UI functional and interactive while preserving the approved visual design, application architecture and business requirements.

All implemented interactions must produce clear and observable responses to user actions. Application state must also behave consistently across relevant screens and navigation flows.

## 3. Unit-Level Outcomes

- Deliver the outcomes defined by the approved child specifications.
- Maintain consistency with `AGENTS.md`, `docs/AI_WORKFLOW_RULES.md`, `docs/ARCHITECTURE.md`, `docs/UI_CONTEXT.md`, and `docs/CODING_STANDARDS.md`.
- Verify each sub-unit before moving to the next one.
- Keep `docs/PROGRESS_TRACKER.md` synchronized with actual progress.
- Ensure interactive UI elements perform their intended actions and provide appropriate visual or functional feedback.
- Ensure each child specification defines its expected interaction behaviour, state handling and verification criteria.
- Maintain consistent application state across relevant screens and navigation flows.
- Preserve the distinction between client-side presentation behaviour and server-authoritative business logic.

## 4. Unit Rules and Boundaries

### 4.1 Client-Side Interaction Scope

- Implement client-side interactions and local state only.
- Use Provider and the approved MVVM approach from `ARCHITECTURE.md`.
- Do not integrate the real API.
- Use mock/repository-backed local data only where needed for interaction demonstrations; do not call the real API.
- Preserve the approved UI designs, screen structures and existing visual requirements.
- Do not introduce new business functionality or modify approved business requirements without explicit approval.
- Every interactive element must have a defined and observable response appropriate to its intended purpose.

### 4.2 Interaction Behaviour

- Buttons must perform their intended actions.
- Selection controls must visibly reflect the currently selected option.
- Forms must provide appropriate input validation and feedback.
- Navigation controls must lead to their intended destinations.
- User actions must produce appropriate UI updates.
- Actions that cannot be completed must provide suitable feedback rather than failing silently.
- Loading, success, empty and error feedback must be handled where relevant to the approved child specification.

### 4.3 State Management and Persistence

Each child specification must identify the state required for its functionality and define how that state should behave.

State handling should distinguish between:

- **Temporary screen state:** Information required only while a particular screen or interaction is active.
- **Session/local application state:** Information that should remain available across relevant screens and navigation flows.
- **Persisted local state:** Information that must remain available after an application restart, where explicitly required by the approved specification.

Additional rules:

- Do not assume that all state must persist permanently.
- Do not introduce persistence requirements that are not supported by the approved specifications.
- State changes must be reflected correctly in the relevant UI.
- State should not be lost unexpectedly during normal navigation.
- Each child specification must identify any state persistence requirements or unresolved decisions.

### 4.4 Business-Rule Boundaries

- Do not duplicate server-authoritative business rules.
- Do not calculate or independently determine final transaction amounts.
- Do not independently determine authoritative product prices, discounts, taxes or delivery charges.
- Do not independently confirm payment completion or order completion.
- Client-side calculations may be used for presentation purposes where appropriate and explicitly identified as provisional.
- Any provisional estimate must not be presented as an authoritative transaction amount.
- Server-authoritative values must remain the responsibility of the backend when API integration is introduced.

### 4.5 Cross-Screen State Consistency

Where information is shared across multiple screens, its presentation must remain consistent.

Examples include:

- Cart contents and cart indicators.
- Product selections and selected options.
- Profile information and saved addresses.
- Checkout selections.
- Notification read/unread status.
- Other shared application state identified by the approved child specifications.

Additional rules:

- Updating shared state must update all relevant UI locations.
- Navigation between related screens must not introduce contradictory state.
- Each child specification must identify relevant dependencies on shared state from other sub-units.
- Do not introduce new shared-state requirements without support from the approved application requirements.

## 5. Sub-Unit Sequence

Complete the following sub-units in numerical order. This table is a planning index; each child file contains its own scope and acceptance criteria.

| Sub-Unit | Title | Approval Status | Implementation Status |
|---|---|---|---|
| 002.001 | Navigation and Application Shell Interactions | Approved | Implemented — Needs Review (commit b3cd769) |
| 002.002 | Authentication Form Interactions | Approved | Partial — Needs Review (commit 3457220) |
| 002.003 | Home and Catalogue Browsing State | Approved | Partial — Needs Review (commit 7ec90fa) |
| 002.004 | Product Details and Selection State | Approved | Partial — in progress (commit 8c752aa) |
| 002.005 | Promotional Package Selection State | Approved | Accepted — Technical Implementation Complete (Project Owner acceptance approved 2026-12-31; automated verification passed; manual emulator/device verification outstanding — documented limitation) |
| 002.006 | Cart Local State and Interactions | Draft | Not Started |
| 002.007 | Profile and Address Form Interactions | Draft | Not Started |
| 002.008 | Checkout and Payment Selection State | Draft | Not Started |
| 002.009 | Orders and Tracking Presentation State | Draft | Not Started |
| 002.010 | Notifications and Quotation Form Interactions | Draft | Not Started |
| 002.011 | Global UI Feedback and State Handling | Draft | Not Started |

## 6. Entry Conditions

- The relevant prior parent unit has been completed and reviewed, except for Unit 001 which begins after project preparation.
- The required project documents and relevant specifications are available.
- Blocking questions for the next child specification have been resolved or explicitly accepted as non-blocking.
- The relevant approved UI references and screen requirements are available for the child being reviewed.
- Any dependencies on previously completed sub-units are identified before implementation begins.

## 7. Exit Conditions

- Every mandatory child specification in this unit has been implemented, verified and accepted.
- Required tests for the unit have been completed.
- Interactive elements perform their intended actions.
- Form validation and feedback behave according to the approved requirements.
- Navigation and relevant state transitions work correctly.
- Required state is preserved according to the approved persistence expectations.
- Shared state remains consistent across relevant screens.
- No client-side implementation duplicates server-authoritative business rules.
- Blocking defects and unresolved dependencies are documented.
- The user has reviewed the unit completion summary.

## 8. Dependencies and Open Decisions

Dependencies and unresolved questions are recorded in the child specifications and project progress tracker.

Do not invent missing requirements to make the unit appear unblocked.

Where a child specification does not define an interaction, persistence requirement, shared-state dependency or business-rule boundary clearly enough:

- Identify the ambiguity.
- Document the relevant question.
- Avoid making unsupported assumptions.
- Request clarification where the decision affects implementation.
- Record accepted non-blocking decisions where appropriate.

## 9. Approval and Progression

This parent plan is approved as the governing specification for Unit 002.

However, approval of this parent specification does not automatically authorize implementation of all its child specifications.

Each child specification must be reviewed and explicitly approved by the user before its implementation begins.

The following workflow must be maintained:

1. Review the next child specification.
2. Identify missing requirements, ambiguities and dependencies.
3. Resolve blocking questions or document accepted non-blocking decisions.
4. Obtain explicit user approval.
5. Implement only the approved scope.
6. Verify the implementation against the child specification.
7. Update `docs/PROGRESS_TRACKER.md`.
8. Proceed to the next sub-unit only after the current one has been verified.

The next parent unit may be planned in advance, but its implementation must not begin until this parent unit is completed and reviewed.

## 10. Cross-Unit Interaction, State Consistency and Verification Requirements

The following requirements apply across all relevant sub-units in Unit 002.

### 10.1 Observable Interaction Outcomes

Every interactive element must have a defined purpose and an observable outcome.

Verification must establish that:

- Buttons and controls respond to user input.
- Selection changes are visibly reflected.
- Forms provide appropriate validation and submission feedback.
- Navigation actions lead to the intended destinations.
- Relevant user actions update the application state correctly.
- Failed or unavailable actions provide appropriate feedback.

The expected behaviour must be defined in the relevant child specification.

### 10.2 State Handling and Persistence

Each child specification must define:

- The state required by the screen or feature.
- Whether the state is temporary, shared across screens or locally persisted.
- Whether the state must survive navigation.
- Whether the state must survive application restarts.
- Any dependencies on state managed by another sub-unit.

Persistence must only be implemented where supported by the approved requirements.

### 10.3 Business-Rule Separation

All sub-units must respect the boundary between client-side interaction and server-authoritative business logic.

- Client-side state may support UI interactions and demonstrations.
- Provisional presentation calculations may be used where appropriate.
- Final transaction amounts and authoritative business decisions must not be independently determined by the client.
- Mock data must not be mistaken for real backend confirmation.
- Future API integration must remain possible without requiring a redesign of the approved business responsibilities.

### 10.4 Cross-Screen State Consistency

Where multiple screens depend on the same application state, changes must be reflected consistently.

Examples include:

- Cart updates reflected in cart indicators and relevant cart screens.
- Product selections reflected wherever the selected product configuration is displayed.
- Profile and address changes reflected in relevant profile and checkout screens.
- Checkout selections maintained throughout the relevant checkout flow.
- Notification status reflected consistently in notification indicators and notification lists.

Only applicable shared-state requirements should be implemented, based on the approved child specifications.

### 10.5 Testing and Verification

Each child specification must define appropriate verification criteria for its scope.

Testing should cover, where relevant:

- Expected interaction behaviour.
- Valid and invalid form inputs.
- Form validation and feedback.
- Navigation and screen transitions.
- State updates and preservation.
- Cross-screen state consistency.
- Loading, empty, error and success states.
- Relevant ViewModel and state-management behaviour.
- Regression checks for previously completed functionality.

Tests must verify the actual approved behaviour rather than introduce new functionality.

### 10.6 Architecture Consistency

Implementation must follow the existing approved architecture.

- Maintain the approved Provider and MVVM approach.
- Keep UI responsibilities separate from state-management responsibilities.
- Use the approved repository approach where local or mock data is required.
- Avoid unnecessary architectural changes.
- Do not replace or contradict `docs/ARCHITECTURE.md`.
- Document architectural gaps or conflicts for review rather than making unsupported structural changes.

### 10.7 Child Specification Responsibilities

Each child specification should define, where applicable:

- Expected user interactions.
- Expected UI responses.
- Required application state.
- State persistence expectations.
- Shared-state dependencies.
- Client-side and server-side responsibility boundaries.
- Acceptance criteria.
- Required verification and testing.

These details must be specific to the child being reviewed and must remain consistent with this parent specification.

### 10.8 Scope Protection

The requirements in this section establish consistency across the unit; they do not independently authorize additional features or changes to approved designs.

Where an improvement appears necessary but is not supported by the existing requirements, it must be documented and submitted for approval before implementation.

---

**Final Status:** Approved
**Approval Scope:** Parent plan approved. Individual child specifications still require explicit approval before implementation.