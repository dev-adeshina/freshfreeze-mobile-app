# Implementation Continuation --- 002.004 Product Details and Selection State

## Assignment

**Current authorized assignment:**
`002.004 — Product Details and Selection State`

Read and follow this continuation instruction together with the approved
specification:

-   `002.004 — Product Details and Selection State`
-   The approved Unit 002 parent specification
-   `AGENTS.md`
-   `docs/PROJECT_OVERVIEW.md`
-   `docs/ARCHITECTURE.md`
-   `docs/UI_CONTEXT.md`
-   `docs/CODING_STANDARDS.md`
-   `docs/AI_WORKFLOW_RULES.md`

The approved child specification is the source of truth for scope,
requirements, implementation decisions, acceptance criteria, and stop
conditions. If this continuation file conflicts with the approved
specification or repository instructions, follow the higher-authority
instruction and report the conflict.

## 1. Role and Execution Rules

Act as the implementation agent for the Fresh Freeze Flutter project.

-   Inspect the repository before making changes.
-   Preserve existing project work and established conventions.
-   Implement only the current authorized assignment, `002.004`.
-   Do not implement, modify, or prepare implementation changes for
    `002.005` or any later child specification.
-   Do not expand the approved scope.
-   Do not invent requirements, UI, product data, option combinations,
    availability, or business rules.
-   Do not claim that files, tests, tracker entries, or verification
    were updated unless the action was actually completed.
-   Do not commit or push changes unless separately and explicitly
    authorized.

## 2. Verify the Assignment and Dependencies First

Before editing files:

1.  Read the approved `002.004` specification in full.
2.  Read the Unit 002 parent specification and relevant repository
    instructions.
3.  Inspect the progress tracker and determine the current
    implementation state of 002.004 and its prerequisites.
4.  Verify the approval status of dependency `001.007`.
5.  Inspect the approved product-details UI, product data model, option
    definitions, suggested-item presentation, and existing navigation
    routes.
6.  Identify which 002.004 requirements are independently implementable
    and which depend on missing or unapproved information.

Do not treat a Draft/Awaiting Review dependency as authoritative.

If 001.007 is not approved, do not implement behaviour that depends on
unapproved requirements. Continue with independently implementable
002.004 functionality when safe, and record the blocked parts precisely.

## 3. Confirmed Implementation Decisions

Apply these decisions exactly:

### Product options

-   Use only product options defined by approved project materials and
    existing local/mock product data.
-   Use an explicitly defined default option only if one exists.
-   Do not invent a default selection, option type, variation, or
    supported combination.
-   Changing a valid product option must update local selection state
    and visible feedback.
-   Do not present unsupported combinations as selectable.

### Quantity

-   Minimum quantity is `1`.
-   Prevent quantity from decreasing below `1`.
-   At quantity `1`, disable the decrease control using an existing
    approved disabled-control pattern where available, or safely prevent
    the action.
-   Do not introduce an arbitrary application-level maximum.
-   Respect any confirmed existing maximum or technical data constraint.
-   Handle technical boundaries safely without inventing a business
    maximum.
-   Changing to another valid product option must preserve the current
    quantity.

### Unavailable options

-   Use only availability information already present in approved data.
-   Follow the approved UI for unavailable options.
-   If the approved UI defines a disabled/unavailable presentation, use
    it.
-   Do not invent availability information or fabricate unavailable
    options.
-   If the presentation is not defined, block only the affected
    unavailable-option presentation and report the missing decision.

### Suggested items

-   Use the selection affordance defined by the approved UI.
-   Navigate to the suggested item's product-details screen only through
    an existing approved route and the required existing product
    identifier.
-   Do not create a new route or destination.
-   If the route or identifier is missing, skip only the dependent
    navigation behaviour and report the blocker.
-   Never silently add a suggested item to the cart.

### Data and business rules

-   Use local/mock data only.
-   Do not introduce real API calls or backend integration.
-   Do not implement inventory validation or authoritative availability
    checks.
-   Do not calculate authoritative prices, discounts, price differences,
    or transaction totals.
-   Do not introduce cart persistence or cart business logic.

## 4. Architecture and UI

-   Follow the approved MVVM and Provider architecture.
-   Preserve the approved Unit 001 product-details UI.
-   Use existing design-system components, styles, spacing, typography,
    and interaction patterns.
-   Keep state management focused on product option selection and
    quantity.
-   Maintain consistent local state across relevant product-details UI
    components.
-   Manage asynchronous lifecycles safely wherever applicable.
-   Avoid unnecessary dependencies and unrelated refactoring.
-   Do not redesign the screen or change unrelated application areas.

## 5. Partial Implementation Rule

An unresolved question must not automatically stop the entire
assignment.

For each requirement:

1.  Determine whether the requirement is supported by approved
    documentation and existing project data.
2.  If confirmed and independently implementable, implement it.
3.  If it depends on missing or unapproved information, do not guess.
4.  Skip only the affected functionality.
5.  Record the requirement ID, missing information, dependency, and
    reason it is blocked.
6.  Continue with other approved and independently implementable
    requirements whenever safe.

Do not mark skipped or blocked requirements as implemented or passed.

Stop the entire assignment only if a blocker prevents safe
implementation of the remaining scope, there is an unresolved conflict
that cannot be resolved from approved materials, or proceeding would
require an unauthorized scope change.

## 6. Requirements and Acceptance-Criteria Traceability

Use the approved 002.004 specification as the authoritative list of FRs
and ACs.

At minimum, verify:

-   Supported product options can be selected.
-   Selected-option feedback is visible and consistent.
-   Unsupported combinations are not fabricated or selectable.
-   Quantity increases and decreases safely.
-   Quantity cannot fall below `1`.
-   Changing a valid option preserves quantity.
-   Suggested-item selection uses the approved affordance.
-   Suggested-item navigation uses an existing approved route and
    identifier when available.
-   Suggested-item selection does not add an item to the cart.
-   No API, inventory, authoritative pricing, transaction, or cart
    behaviour is introduced.
-   The implementation follows project architecture and design-system
    rules.

For every acceptance criterion, record one of: - Passed --- with
evidence. - Blocked --- with the exact reason and dependency. - Not
applicable --- with an explanation supported by the specification.

Do not report a blocked criterion as passed.

## 7. Testing and Verification

-   Add or update tests for product option selection and selected-state
    feedback.
-   Test that changing a valid option preserves quantity.
-   Test quantity increase and decrease.
-   Test the minimum quantity boundary of `1`.
-   Test invalid quantity handling and relevant technical boundaries.
-   Test unsupported or unavailable option combinations using only
    confirmed data.
-   Test suggested-item navigation when the approved route and
    identifier exist.
-   Verify suggested-item selection does not add items to the cart.
-   Verify no real API calls or out-of-scope business logic were
    introduced.
-   Run relevant Flutter/Dart tests and static analysis.
-   Perform manual emulator/device verification when visible UI or
    platform behaviour changes.
-   Record the exact commands run and their actual results.
-   If a command cannot run, record why. Do not claim it passed.

## 8. Progress Tracker

Update `docs/PROGRESS_TRACKER.md` only in accordance with the
repository's workflow and the actual work completed.

-   Record the correct status for 002.004.
-   Do not mark 002.004 Completed unless all applicable mandatory
    criteria have passed and any blocked criteria are transparently
    recorded in accordance with the specification.
-   Do not alter the status of other child specifications unless
    required by an explicitly approved workflow instruction.
-   Do not claim the tracker was updated if it was not.

## 9. Git and Change Control

-   Do not commit or push.
-   Do not discard, overwrite, or revert unrelated existing work.
-   Inspect the working tree before and after implementation.
-   Keep changes limited to 002.004 and necessary tests or documentation
    directly associated with it.
-   Report unexpected pre-existing changes rather than overwriting them.

## 10. Stop and Clarification Conditions

Stop and request clarification when:

-   A missing dependency prevents safe implementation of the remaining
    scope.
-   Approved project materials conflict and the conflict cannot be
    resolved.
-   A required product option, data field, route, or UI behaviour would
    have to be invented.
-   The requested change would expand the approved scope.
-   The existing architecture makes the approved implementation unsafe
    or incompatible.

Where only one feature is affected, do not stop unrelated, independently
implementable work.

## 11. Completion Report

At the end, provide a concise but complete report containing:

1.  Assignment ID and title.
2.  Implementation status.
3.  Summary of implemented functionality.
4.  Files created or modified.
5.  Functional requirements addressed.
6.  Acceptance criteria results, including evidence.
7.  Tests and static-analysis commands with actual outcomes.
8.  Manual verification performed.
9.  Blocked or skipped functionality, with requirement IDs and exact
    reasons.
10. Dependency verification results, especially 001.007.
11. Progress tracker changes.
12. Confirmation that no API integration, cart behaviour, authoritative
    pricing, inventory validation, new routes, or work on 002.005+ was
    introduced.
13. Any clarification needed before the remaining blocked work can
    proceed.

Be truthful about incomplete work. Do not claim full completion if
mandatory criteria remain blocked or unverified.

## 12. Final Execution Boundary

Implement and verify **002.004 --- Product Details and Selection State
only**.

Do not begin, implement, or modify `002.005` or any subsequent child
specification.

Do not commit or push.

Follow the approved specification, preserve existing project work,
implement all safe and confirmed requirements, document isolated
blockers, and provide the required completion report.