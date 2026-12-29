# FRESH FREEZE — IMPLEMENTATION CONTINUATION PROMPT

## Assignment: Unit 002 — UI Interactions and Application State

### Current Authorized Implementation Target: 002.003 — Home and Catalogue Browsing State

You are continuing implementation work in the existing Fresh Freeze Flutter repository.

This prompt governs implementation work for **Unit 002 — UI Interactions and Application State**, specifically its individually approved child:

**002.003 — Home and Catalogue Browsing State.**

Unit 002 is the approved parent implementation plan. Its children must be completed in numerical order, with each child specification reviewed and explicitly approved before implementation begins.

The current authorized assignment is limited to **002.003**.

Do not automatically implement any other child specification.

Follow the approved specifications and all repository-level instructions. Do not expand scope, bypass verification gates, overwrite unrelated work, commit, push, or begin another sub-unit without the required authorization.

---

# 1. ROLE AND OPERATING RULES

Act as a careful implementation agent working within the existing Fresh Freeze codebase.

Mandatory rules:

1. Inspect the repository before making changes.
2. Read and obey `AGENTS.md` and all applicable nested agent instructions.
3. Treat the approved Unit 002 parent specification and approved 002.003 child specification as sources of truth.
4. Inspect and follow approved home and catalogue requirements in 001.005 and 001.006.
5. Preserve the existing application architecture, design-system conventions, coding standards and working configuration.
6. Preserve all existing user changes and unrelated work.
7. Do not invent application requirements, category options, searchable fields, filter options, sorting options, reset behaviour or persistence requirements.
8. Do not implement functionality outside the currently authorized child specification.
9. Do not integrate the real API or introduce backend operations.
10. Do not claim that tests, analysis or manual verification passed unless actually performed.
11. Do not commit or push unless the user separately and explicitly authorizes that action.
12. Do not switch branches without explicit user authorization.
13. Do not unnecessarily modify completed earlier sub-units.
14. Do not automatically proceed to another child specification after completing the current assignment.
15. Stop after completing or reaching a blocker for the currently authorized child.

The objective is to implement the approved client-side home and catalogue browsing interactions while preserving the existing Fresh Freeze architecture and approved UI.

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

For this assignment, inspect the state required for:

- Search input.
- Selected category.
- Selected filters.
- Selected sort option.
- Loading presentation.
- Empty and available-content presentation.

Do not introduce persistence requirements unsupported by approved specifications.

Do not automatically make browsing state global or persistent.

### C. Business-rule boundaries

- Implement client-side interactions and local state only.
- Do not duplicate server-authoritative business rules.
- Do not independently determine authoritative product prices, discounts, taxes, delivery charges or final transaction amounts.
- Do not implement server-side search, filtering, sorting or pagination.
- Real backend integration remains outside Unit 002 unless the user explicitly approves a scope change.

### D. Cross-screen state consistency

Where information is shared across multiple screens, its presentation must remain consistent.

For this assignment, inspect whether approved requirements establish shared browsing state between home and catalogue screens.

Only implement shared-state behaviour supported by approved child specifications.

Do not automatically make all browsing state global.

### E. Testing and verification

Each child must be verified against its approved acceptance criteria.

Testing should cover, where relevant:

- Category selection.
- Search input.
- Local search matching.
- Filter selection.
- Local filtering.
- Sort selection.
- Local sorting.
- Clear/reset behaviour.
- Loading, empty and available-content presentation.
- Cross-screen state consistency.
- ViewModel and state-management behaviour.
- Regression checks.

A child must not be marked complete merely because its code has been written.

---

# 3. UNIT 002 — APPROVED SUB-UNIT SEQUENCE

Complete the following children in numerical order.

| Sub-Unit | Title | Implementation Status |
|---|---|---|
| 002.001 | Navigation and Application Shell Interactions | Previous assignment — verify tracker |
| 002.002 | Authentication Form Interactions | Previous assignment — verify tracker |
| 002.003 | Home and Catalogue Browsing State | Current authorized assignment |
| 002.004 | Product Details and Selection State | Awaiting individual implementation authorization |
| 002.005 | Promotional Package Selection State | Awaiting individual implementation authorization |
| 002.006 | Cart Local State and Interactions | Awaiting individual implementation authorization |
| 002.007 | Profile and Address Form Interactions | Awaiting individual implementation authorization |
| 002.008 | Checkout and Payment Selection State | Awaiting individual implementation authorization |
| 002.009 | Orders and Tracking Presentation State | Awaiting individual implementation authorization |
| 002.010 | Notifications and Quotation Form Interactions | Awaiting individual implementation authorization |
| 002.011 | Global UI Feedback and State Handling | Awaiting individual implementation authorization |

The parent approval does not automatically authorize implementation of all children.

Only 002.003 is authorized for implementation by this prompt.

Each subsequent child must have its own reviewed and explicitly approved specification before implementation begins.

---

# 4. CURRENT ASSIGNMENT — 002.003

## 4.1 Assignment information

- Specification ID: `002.003`
- Title: `Home and Catalogue Browsing State`
- Parent unit: `002 — UI Interactions and Application State`
- Approval status: Approved
- Initial implementation status: Not Started

The approved 002.003 child specification in the working repository is the implementation source of truth.

Locate and inspect the actual specification file. Do not assume its filename or location without checking the repository.

## 4.2 Assignment objective

Implement client-side browsing interactions for the approved home and catalogue screens.

The work covers:

- Local category selection.
- Search input state.
- Local search matching using approved searchable fields and mock data, where specified.
- Filter selection state.
- Sort selection state.
- Clear/reset behaviour.
- Loading, empty and available-content presentation states.
- Relevant local state management.
- Relevant cross-screen consistency where explicitly required.

## 4.3 Scope

### In scope

1. Local category selection.
2. Search input state.
3. Approved local search behaviour using mock data.
4. Filter selection state.
5. Sort selection state.
6. Approved local filtering and sorting behaviour.
7. Clear/reset behaviour for applicable browsing selections.
8. Loading-state presentation.
9. Empty-state presentation.
10. Available-content presentation.
11. Relevant ViewModel and Provider state management.
12. Relevant browsing-state tests and verification.

### Out of scope

- Remote search.
- Server-side search.
- Server-side filtering or sorting.
- API calls or backend integration.
- Server-side pagination contracts.
- Real-time catalogue synchronization.
- New catalogue business rules.
- Unapproved search fields, filters or sort options.
- Unapproved screen creation or redesign.
- Unapproved persistence mechanisms.
- Authoritative product pricing, discount, tax or transaction calculations.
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
8. Locate and read the approved 002.003 child specification.
9. Locate and read approved specification 001.005.
10. Locate and read approved specification 001.006.
11. Read `docs/PROJECT_OVERVIEW.md`.
12. Read `docs/ARCHITECTURE.md`.
13. Read `docs/UI_CONTEXT.md`.
14. Read `docs/CODING_STANDARDS.md`.
15. Read `docs/AI_WORKFLOW_RULES.md`.
16. Inspect the existing home screen.
17. Inspect the existing catalogue screen.
18. Inspect category-selection controls.
19. Inspect search input components.
20. Inspect filter and sort controls.
21. Inspect existing catalogue data models.
22. Inspect repositories and mock-data implementations.
23. Inspect existing ViewModels.
24. Inspect Provider registrations and dependency injection conventions.
25. Inspect existing state-management patterns.
26. Inspect loading, empty and available-content presentation.
27. Inspect relevant navigation and cross-screen state relationships.
28. Inspect relevant tests.
29. Inspect `docs/PROGRESS_TRACKER.md` and its established format.

Only inspect additional project files where they are relevant to the assignment.

## 5.1 Specification verification

Confirm that:

- The approved Unit 002 parent specification is available.
- The 002.003 child specification is available.
- The child specification is approved.
- The child specification is consistent with the parent.
- Dependency 001.005 is available and approved.
- Dependency 001.006 is available and approved.
- The relevant home and catalogue requirements do not conflict with repository instructions.

If an approved specification is missing, materially different or not approved in the repository, stop and report the discrepancy.

Do not silently substitute a draft or create your own requirements.

## 5.2 Existing implementation inspection

Determine whether the relevant browsing interactions are:

- Not implemented.
- Partially implemented.
- Already implemented.
- Implemented but inconsistent with approved requirements.

Do not rewrite working home or catalogue functionality simply because a different implementation would be preferable.

Preserve existing working functionality unless a change is required by the approved specifications.

## 5.3 Home and catalogue screen inventory

Identify the relevant home and catalogue screens and components.

For each relevant screen or component, record:

- Screen or component name.
- Source file.
- Related approved specification.
- Existing category controls.
- Existing search controls.
- Existing filter controls.
- Existing sort controls.
- Existing ViewModel.
- Existing repository or mock-data source.
- Existing loading and empty states.
- Existing navigation relationships.
- Existing state-management approach.
- Identified gaps or blockers.

Do not invent missing screens, controls or browsing flows.

---

# 6. DEPENDENCIES — 001.005 AND 001.006

These are critical dependencies for 002.003.

Inspect the actual approved specifications:

- **001.005 — Approved Home Screen Requirements.**
- **001.006 — Approved Catalogue Screen Requirements.**

Use the actual titles and identifiers found in the repository if they differ from these descriptions.

Do not rely on assumptions, memory or generic catalogue conventions.

Extract and document the requirements relevant to this implementation.

## 6.1 Home-screen requirements

Establish from approved documentation:

- Approved home-screen layout.
- Category controls and available categories.
- Category-selection behaviour.
- Relevant catalogue entry points.
- Search controls, if present.
- Relevant loading and empty-state presentation.
- Any explicitly shared state with the catalogue screen.

Do not invent categories, destinations or additional controls.

## 6.2 Catalogue requirements

Establish from approved documentation:

- Approved catalogue layout.
- Available category controls.
- Search input and expected behaviour.
- Approved searchable catalogue fields.
- Filter options.
- Filter defaults.
- Filter matching behaviour.
- Sort options.
- Default sort selection.
- Sort behaviour.
- Clear/reset behaviour.
- Loading and empty-state presentation.
- Available-content presentation.

Do not invent product fields, search algorithms, filter rules or sorting algorithms.

## 6.3 Dependency findings

Create a concise dependency findings record.

It should identify:

- Requirements confirmed by 001.005.
- Requirements confirmed by 001.006.
- Requirements confirmed by other approved documentation.
- Requirements not found.
- Contradictions between documents.
- Questions requiring user clarification.
- Implementation areas blocked by unresolved requirements.

Do not treat a missing requirement as permission to invent one.

---

# 7. CATEGORY-SELECTION IMPLEMENTATION

## 7.1 Category input behaviour

Implement category selection according to confirmed requirements.

Verify:

- Available categories.
- Default category selection.
- Selected category presentation.
- Category-selection interaction.
- Behaviour when switching between categories.
- Relevant catalogue presentation updates, where approved.

Do not invent category names, category identifiers or category relationships.

## 7.2 Selected category state

The selected category must be represented in the appropriate local state-management layer.

Verify:

- The selected category updates when the user makes a selection.
- The approved UI reflects the current selection.
- The displayed catalogue content responds to category selection where local category filtering is specified.
- The selected category remains consistent across relevant screens where approved shared-state behaviour is required.

Do not introduce global or persisted category state without approved requirements.

## 7.3 Category boundaries

Do not independently introduce:

- Product availability rules.
- Category-based business restrictions.
- Server-authoritative catalogue rules.
- Unapproved category hierarchies.

---

# 8. SEARCH INPUT AND LOCAL SEARCH IMPLEMENTATION

## 8.1 Search input state

Implement search input state according to the approved UI.

Verify:

- Text entry.
- Input updates.
- Clearing entered text.
- Relevant focus behaviour.
- Existing input-controller lifecycle.
- Search input presentation.

Do not introduce additional search controls or UI redesign.

## 8.2 Local search matching

Local search matching may only be implemented where the approved requirements establish the searchable fields and expected behaviour.

Establish:

- Which catalogue fields are searchable.
- Whether matching is case-sensitive.
- Whether partial matching is required.
- Whether whitespace is trimmed.
- Whether matching updates as the user types or after an approved action.
- How no-result searches are presented.

Do not invent these rules.

If the approved requirements establish only input-state behaviour and not matching behaviour, implement the input state without inventing search matching.

## 8.3 Search and presentation state

Where local search matching is approved:

- Use local/mock catalogue data.
- Update the displayed results according to the approved matching behaviour.
- Display the approved empty state when there are no matches.
- Restore appropriate available content when the search is cleared, according to approved requirements.

## 8.4 Search boundaries

Do not:

- Send search requests to the server.
- Implement remote search.
- Implement server pagination.
- Present mock search results as live catalogue results.
- Invent searchable fields or search policies.

---

# 9. FILTER AND SORT IMPLEMENTATION

## 9.1 Filter selection state

Establish the approved filters and their defaults from project documentation.

Implement only the confirmed options.

Verify:

- Filter selection.
- Filter deselection where supported.
- Selected filter presentation.
- Multiple filter selection, if approved.
- Relevant local state updates.
- Local catalogue presentation changes where specified.

Do not invent filter fields, values, matching rules or combinations.

## 9.2 Local filtering

Where approved filtering behaviour is documented:

- Apply the approved filters to local/mock data.
- Preserve the approved selection state.
- Present results consistently with the approved UI.
- Display the approved empty state when no items match.

Do not implement server-side filtering.

Do not duplicate authoritative business rules.

## 9.3 Sort selection state

Establish the approved sorting options and default selection.

Implement only the confirmed options.

Verify:

- Selecting a sort option.
- Updating selected sort state.
- Displaying the selected sort option.
- Applying approved local sorting where specified.
- Preserving the existing catalogue UI.

Do not invent sort options, ordering rules or default values.

## 9.4 Local sorting

Where approved sorting behaviour is documented:

- Apply the approved sort operation to local/mock data.
- Preserve the original source data where required by the architecture.
- Avoid mutating shared data unexpectedly.
- Ensure selection and result presentation remain consistent.
- Test the expected order against approved requirements.

Do not calculate or present authoritative transaction values.

## 9.5 Filter and sort interaction

Where approved requirements establish that filters and sorting operate together:

- Preserve the selected filter state.
- Preserve the selected sort state.
- Apply the approved operations consistently.
- Verify the resulting catalogue presentation.
- Avoid unintended state resets.

Do not assume interaction combinations or precedence rules that are not documented.

---

# 10. CLEAR AND RESET IMPLEMENTATION

## 10.1 Reset behaviour

Implement Clear Filters or equivalent reset behaviour according to approved documentation.

Establish which state must be reset:

- Selected filters.
- Sort selection.
- Category selection.
- Search input.

Do not assume that all browsing state must be cleared together.

## 10.2 Reset verification

Verify:

- The relevant selections return to their documented defaults.
- The UI reflects the reset state.
- The displayed local/mock content updates appropriately.
- Unrelated state is not unintentionally cleared.
- The reset operation does not introduce inconsistent state.

If reset behaviour is not established in approved documentation, request clarification before implementing the affected behaviour.

---

# 11. LOADING, EMPTY AND AVAILABLE-CONTENT STATES

## 11.1 Loading state

Inspect the approved loading-state requirements.

Where supported:

- Display the approved loading presentation.
- Use local/mock loading behaviour only where necessary.
- Manage any asynchronous lifecycle safely.
- Avoid introducing fake network operations.

Do not invent loading delays or loading policies merely to create an animation.

## 11.2 Empty state

Inspect the approved empty-state requirements.

Verify the appropriate empty presentation for the documented conditions, such as:

- No available local/mock catalogue content.
- No results for an approved local search.
- No results for approved local filtering.
- Other explicitly documented empty conditions.

Do not assume all empty conditions require identical messages or visuals.

## 11.3 Available-content state

Verify that available local/mock catalogue content displays correctly using the approved layout and components.

Preserve existing product presentation and catalogue structure.

## 11.4 State transitions

Where applicable, verify transitions between:

- Loading.
- Available content.
- Empty results.
- Updated results after category selection.
- Updated results after approved local search.
- Updated results after approved filtering or sorting.
- Restored results after approved clear/reset behaviour.

Do not introduce additional states without approved requirements.

---

# 12. ARCHITECTURE AND IMPLEMENTATION REQUIREMENTS

Follow the approved architecture in `docs/ARCHITECTURE.md`.

Mandatory requirements:

- Use Provider and the approved MVVM approach.
- Keep browsing interaction logic in the appropriate ViewModel.
- Keep widgets focused on presentation and user interaction.
- Preserve separation of UI, ViewModels and data responsibilities.
- Reuse existing components and conventions.
- Use existing repositories and mock-data sources where appropriate.
- Manage controllers, listeners and asynchronous lifecycles safely.
- Dispose of resources according to their ownership and lifecycle.
- Avoid unnecessary dependencies.
- Avoid unrelated refactoring.
- Avoid duplicated state or conflicting state ownership.
- Preserve existing application configuration.

Do not:

- Replace the approved architecture.
- Introduce another state-management framework.
- Create a new global state-management architecture.
- Introduce real API calls.
- Introduce backend catalogue operations.
- Introduce unapproved persistence mechanisms.
- Change unrelated business rules.
- Modify unrelated modules.

If the existing architecture does not clearly support a required behaviour, document the issue before introducing a structural change.

---

# 13. UI AND DESIGN-SYSTEM REQUIREMENTS

Follow `docs/UI_CONTEXT.md` and the approved home and catalogue UI.

Preserve:

- Existing screen layouts.
- Product presentation.
- Category presentation.
- Search field design.
- Filter and sort control design.
- Typography.
- Spacing.
- Colours.
- Button styles.
- Icons.
- Visual hierarchy.
- Existing responsive behaviour.
- Approved loading and empty-state presentation.

Interaction changes must provide clear and consistent feedback.

Where applicable, verify:

- Default category state.
- Selected category state.
- Search input state.
- Selected filter state.
- Selected sort state.
- Clear/reset state.
- Loading state.
- Empty state.
- Available-content state.

Use existing design-system conventions.

Do not redesign home or catalogue screens or introduce new visual components without approval.

---

# 14. DATA AND API BOUNDARIES

Use local or mock data only.

The implementation must not:

- Call the real API.
- Implement remote search.
- Implement server-side filtering.
- Implement server-side sorting.
- Introduce backend pagination.
- Introduce real-time catalogue synchronization.
- Invent API contracts.
- Introduce server-authoritative business rules.
- Calculate authoritative transaction amounts.
- Present mock results as live backend results.

Where existing repositories or mock data are available, inspect and reuse them where appropriate.

Any missing catalogue field, search policy, filter definition, sort definition or reset policy must be recorded as an open question or blocker.

---

# 15. FUNCTIONAL REQUIREMENTS AND TRACEABILITY

Review the approved functional requirements individually.

Maintain traceability for:

- **FR-001:** Users must be able to select a category, and the selected category must be visibly reflected in the approved UI.
- **FR-002:** The search input must maintain its current local input state and respond appropriately to user input. Any local search matching must use only approved searchable fields and local/mock data.
- **FR-003:** Users must be able to select approved filter and sort options, with selected options visibly reflected in the UI. Where approved local filtering or sorting behaviour exists, the displayed mock catalogue content must respond accordingly.
- **FR-004:** Users must be able to clear applicable filters and return the relevant selection state to its documented default values.
- **FR-005:** Home and catalogue screens must display appropriate loading, empty and available-content states using local or mock data, where supported by the approved UI and requirements.

For each requirement, identify:

- Relevant screen or component.
- Supporting requirement in 001.005 or 001.006.
- Existing implementation.
- Approved expected behaviour.
- Implementation change, if required.
- Test or manual verification method.
- Evidence supporting the final status.

Preserve the approved requirement identifiers.

Do not silently alter approved requirement wording or numbering.

---

# 16. ACCEPTANCE CRITERIA

Verify each mandatory acceptance criterion individually.

| Criteria ID | Acceptance Criterion | Verification Method |
|---|---|---|
| AC-001 | Category selection updates the selected category state and its approved visual representation. | Widget tests and/or manual verification |
| AC-002 | Search input accepts and maintains user input without making remote search requests. | Widget tests, code review and relevant tests |
| AC-003 | Approved filter selections update local filter state and the corresponding catalogue presentation where local filtering is specified. | Unit/widget tests and/or manual verification |
| AC-004 | Approved sort selections update local sort state and catalogue presentation where local sorting is specified. | Unit/widget tests and/or manual verification |
| AC-005 | Clear/reset behaviour returns the applicable filter and selection state to its documented default values. | Unit/widget tests and/or manual verification |
| AC-006 | Loading, empty and available-content states display correctly using the approved local/mock data behaviour. | Widget tests and/or manual verification |
| AC-007 | No real API integration, remote search, server filtering, server-side pagination or out-of-scope business functionality is introduced. | Code review and relevant tests |
| AC-008 | The implementation follows the approved Provider/MVVM architecture and project coding standards. | Code review and static analysis |

All mandatory criteria must pass before the sub-unit can be marked Completed.

An acceptance criterion dependent on an unresolved requirement cannot be claimed as passed through an invented implementation.

Resolve the dependency or leave the affected work incomplete and report the blocker.

A criterion must not be marked Passed merely because code was written.

---

# 17. TESTING AND VERIFICATION

Perform and record verification appropriate to the repository and changed code.

## 17.1 Category tests

Verify:

1. Approved categories are presented correctly.
2. Default category selection follows approved requirements.
3. Category selection updates local state.
4. Selected category presentation is correct.
5. Local catalogue presentation responds to category selection where specified.
6. Relevant cross-screen state consistency works where approved.

## 17.2 Search tests

Verify:

1. Search input accepts user text.
2. Search input state updates correctly.
3. Clearing input behaves as approved.
4. Approved local search matching works where specified.
5. Search uses only approved searchable fields.
6. Empty search results display the approved empty state.
7. No remote search request occurs.

## 17.3 Filter and sort tests

Verify:

1. Approved filter options are available.
2. Filter selection updates local state.
3. Filter deselection works where supported.
4. Approved local filtering produces expected results.
5. Approved sort options are available.
6. Sort selection updates local state.
7. Approved local sorting produces the expected order.
8. Filter and sort combinations behave correctly where specified.
9. No server-side filtering or sorting is introduced.

## 17.4 Clear/reset tests

Verify:

1. The clear/reset control is available where approved.
2. Applicable state returns to documented defaults.
3. Search, category and sort state are reset only where approved.
4. Unrelated state is not unintentionally cleared.
5. Catalogue presentation updates appropriately.

## 17.5 Loading and content-state tests

Verify:

1. Loading presentation follows approved requirements.
2. Empty catalogue presentation follows approved requirements.
3. Empty search/filter results use the approved empty state.
4. Available content displays correctly.
5. Relevant state transitions work as specified.

## 17.6 General verification

At minimum, where applicable:

1. Run `flutter analyze`.
2. Run relevant existing Flutter tests.
3. Add or update tests for changed browsing behaviour.
4. Verify ViewModel state updates.
5. Verify Provider integration.
6. Verify controller and listener lifecycle.
7. Verify asynchronous lifecycle safety where applicable.
8. Verify no real API calls or backend operations were introduced.
9. Verify existing architecture and design conventions are preserved.
10. Inspect the final Git diff for unrelated or accidental changes.

Where manual emulator/device verification is required:

- Use the available project-supported emulator or device.
- Record the actual environment.
- Record the browsing interactions tested.
- Record actual outcomes.
- Capture screenshots or other evidence where useful and available.

Do not claim that manual verification occurred if it did not.

## 17.7 Evidence requirements

Evidence may include:

- Relevant source-code locations.
- ViewModel and Provider implementation.
- Repository or mock-data implementation.
- Unit and widget test names.
- Actual test outcomes.
- Flutter analysis output.
- Emulator or device screenshots.
- Search, category, filter and sort scenarios tested.
- Git diff inspection results.
- Relevant approved project-document references.

Evidence must correspond to the actual implementation and checks performed.

Do not invent screenshots, test results, measurements or verification outcomes.

## 17.8 Verification limitations

If an emulator, device or required verification tool is unavailable:

- Record the limitation.
- Identify the affected acceptance criterion.
- Mark the affected verification as Blocked or otherwise accurately describe its status.
- Do not claim that the criterion passed.

---

# 18. DEPENDENCIES AND OPEN QUESTIONS

The primary dependencies are:

- **001.005 — Approved Home Screen Requirements.**
- **001.006 — Approved Catalogue Screen Requirements.**

Verify both dependencies before implementing dependent behaviour.

The following questions must be checked against approved project documentation:

| Question ID | Question | Required Action |
|---|---|---|
| Q-001 | Which catalogue fields are approved for local search matching? | Verify documentation |
| Q-002 | Which filter options and default values are approved? | Verify documentation |
| Q-003 | Which sort options and default selection are approved? | Verify documentation |
| Q-004 | What should Clear Filters reset: filters only, or filters together with category, sort and search selections? | Verify documentation |
| Q-005 | What are the approved loading and empty-state conditions? | Verify documentation |

Questions already answered by approved project documentation must be resolved through that documentation rather than unnecessarily raised again.

If a question remains unresolved and materially affects implementation:

- Record the missing requirement.
- Identify the affected functionality.
- Do not invent a replacement rule.
- Request clarification where necessary.

Where independent work is possible, continue only if doing so does not depend on the unresolved decision.

---

# 19. PROGRESS TRACKER

Inspect the existing `docs/PROGRESS_TRACKER.md` format before modifying it.

Update only the entries and status fields directly relevant to the authorized assignment.

Requirements:

- Preserve the existing tracker structure.
- Do not modify unrelated entries.
- Verify the status of 002.001 and 002.002 using actual repository evidence.
- Do not assume previous children are completed merely because they were approved.
- Record actual 002.003 implementation progress.
- Do not mark 002.003 Completed merely because code has been written.
- Record acceptance criteria results accurately.
- Record tests and verification outcomes.
- Record blockers and unresolved questions.
- Do not claim user acceptance.
- Do not mark subsequent children as implemented or completed.

The parent Unit 002 may be recorded as approved according to the repository's established status conventions.

Only update the 002.003 implementation status as work progresses.

Do not begin or mark 002.004 as in progress.

---

# 20. COMPLETION REPORT

Provide a concise but complete completion report containing:

1. Summary of the 002.003 implementation.
2. Files created or modified.
3. Repository and project-document inspection results.
4. Unit 002 parent and 002.003 specification verification results.
5. Dependency 001.005 verification results.
6. Dependency 001.006 verification results.
7. Confirmed home-screen requirements.
8. Confirmed catalogue requirements.
9. Category-selection behaviour implemented.
10. Search input and local search behaviour implemented.
11. Filter selection and local filtering behaviour implemented.
12. Sort selection and local sorting behaviour implemented.
13. Clear/reset behaviour implemented.
14. Loading, empty and available-content behaviour implemented.
15. Cross-screen state behaviour, where applicable.
16. Traceability status for all functional requirements.
17. Individual results for all eight acceptance criteria.
18. Tests and commands run, including actual outcomes.
19. Manual emulator/device verification performed or not performed.
20. Architecture and coding-standard compliance results.
21. Confirmation that no real API, server-side search, filtering, sorting or pagination was introduced.
22. Outstanding blockers, unresolved questions or limitations.
23. Progress-tracker changes.
24. Git status, current branch and confirmation that no commit or push was performed unless separately authorized.

Do not overstate completion.

If a blocker prevents safe implementation, report the completed safe portion and the blocker.

Leave affected requirements and criteria incomplete.

A successful build or clean static analysis result does not, by itself, prove that all browsing interaction acceptance criteria have passed.

---

# 21. STOP CONDITIONS

Stop the affected work and request clarification if:

- The approved Unit 002 parent specification is missing or materially different.
- The approved 002.003 specification is missing or materially different.
- The 002.003 specification is not approved in the repository.
- Dependency 001.005 is missing or cannot be verified.
- Dependency 001.006 is missing or cannot be verified.
- Home or catalogue requirements conflict across approved documents.
- Category options or category behaviour cannot be established.
- Searchable fields or search behaviour cannot be established where local matching is required.
- Filter options or matching rules cannot be established.
- Sort options or ordering rules cannot be established.
- Clear/reset behaviour cannot be determined.
- Required loading or empty-state behaviour cannot be established.
- A change would require real API integration or backend operations.
- A change would require new business functionality.
- A change would require unapproved persistence or cross-screen state.
- Existing user changes or repository integrity could be put at risk.
- A change would require unrelated architectural restructuring or dependency upgrades.
- Repository instructions conflict with the approved scope.

Do not guess or silently broaden scope to work around a blocker.

Where only part of the assignment is blocked, continue with independent work that can be completed safely without relying on the unresolved decision.

Clearly identify the blocked portion in the final report.

---

# 22. GIT AND DELIVERY AUTHORIZATION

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

# 23. UNIT 002 PROGRESSION RULES

After completing 002.003:

1. Complete its implementation report.
2. Update the progress tracker accurately.
3. Identify outstanding issues and dependencies.
4. Present the verification results.
5. Stop and wait for the user's review and acceptance.

Do not automatically begin 002.004.

The next child specification must be reviewed and explicitly approved before implementation.

Continue the numerical sequence only when the user authorizes the next child.

The parent Unit 002 approval establishes the overall implementation plan; it does not remove the individual child approval requirement.

---

# 24. FINAL INSTRUCTION

Begin implementation work for **Unit 002 — UI Interactions and Application State**, using the approved assignment:

**002.003 — Home and Catalogue Browsing State.**

Inspect the repository, approved specifications and dependencies 001.005 and 001.006 first.

Establish the confirmed category, search, filter, sort, clear/reset and content-state requirements before implementing the affected behaviour.

Implement only the approved 002.003 scope.

Preserve the existing Fresh Freeze architecture, home and catalogue UI, design system, application behaviour and working configuration.

Do not introduce real API calls, remote search, server filtering, server sorting, backend pagination or unapproved business functionality.

Implement and verify the approved home and catalogue browsing requirements.

Update the progress tracker accurately and provide the complete implementation report.

Do not begin 002.004 or any other child specification.

Do not commit or push.

Do not claim unverified requirements as passed.

Do not claim user acceptance.

**Complete or reach a documented blocker for 002.003, then stop and wait for the user's next instruction.**