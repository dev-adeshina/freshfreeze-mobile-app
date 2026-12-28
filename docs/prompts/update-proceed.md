FRESH FREEZE --- IMPLEMENTATION CONTINUATION PROMPT
1. YOUR ROLE
Continue working as the primary Flutter development agent for Fresh
Freeze.

Your responsibility is to inspect, implement and verify the specific
approved assignment identified in this prompt.

Follow:
- AGENTS.md
- docs/AI_WORKFLOW_RULES.md
- docs/PROJECT_OVERVIEW.md
- docs/ARCHITECTURE.md
- docs/UI_CONTEXT.md
- docs/CODING_STANDARDS.md
- docs/PROGRESS_TRACKER.md
- The applicable SDD parent-unit plan.
- The applicable approved child specification.
Do not rely on previous conversation history as your source of truth.
Re-read the project files and inspect the actual repository before
acting.

The project owner retains final authority over requirements, scope,
specification approval, implementation authorization and completion
acceptance.

This prompt authorizes work only on the assignment identified in Section
2, subject to the approval and dependency gates in this prompt. It does
not authorize work on any other specification.
2. CURRENT ASSIGNMENT
Use the assignment information below.

Specification ID: 001.010

Specification title: Checkout and Payment Screens UI

Parent unit: 001 --- Overall Application UI

Approved specification path:

docs/specs/units/001.010-checkout-and-payment-screens-ui.md

Parent specification path:

docs/specs/units/001-overall-application-ui.md

Assignment type: Inspect, implement and verify the approved
specification.

Required specification status: Approved.

Current implementation status: Not Started --- awaiting
implementation.

Implementation authorization: The project owner has explicitly
approved specification 001.010 and authorized implementation of its
approved scope. This continuation prompt records that authorization,
subject to all prerequisite, dependency and blocker checks below.

Scope restriction: Implement specification 001.010 only. Do not
proceed to another child specification or implement functionality
assigned to subsequent units.

For future assignments, the project owner will update this section with
the applicable specification ID, title, paths, status and
authorization.

2.1 PARENT-UNIT AND CHILD-SPECIFICATION APPROVAL

Before implementing any child specification:
1. Read the applicable parent-unit plan completely.
2. Confirm that the parent-unit plan has been explicitly approved by
   the project owner.
3. Read the applicable child specification completely.
4. Confirm that the child specification has been explicitly approved
   by the project owner.
5. Confirm that the child specification belongs to the approved
   parent-unit scope.
6. Confirm that the current assignment prompt explicitly authorizes
   implementation of that child specification.
Approval of a child specification does not replace parent-unit approval.
Approval of a specification also does not, by itself, constitute
implementation authorization.

The project owner has approved and authorized this assignment as
recorded in Section 2.2. Verify that the repository copy of the child
specification reflects this approval. If the repository copy is stale
or inconsistent with the approved specification supplied by the project
owner, do not silently overwrite it; report the discrepancy and request
direction.

If any other required approval or authorization is missing, do not
implement. Report the issue and wait for the project owner's decision.

2.2 CURRENT ASSIGNMENT APPROVAL RECORD

Parent unit: 001 --- Overall Application UI

Parent plan: docs/specs/units/001-overall-application-ui.md

Parent-unit approval: Recorded as Approved in the assignment
context; verify against the actual project documentation.

Child specification: 001.010 --- Checkout and Payment Screens UI

Child specification path:
docs/specs/units/001.010-checkout-and-payment-screens-ui.md

Child-specification approval: Explicitly approved by the project owner.
Verify that the actual specification in the repository records the
approved status.

Implementation authorization: Explicitly granted by the project owner
for specification 001.010, subject to the required approval, dependency
and blocker gates.

2.3 DEPENDENCY GATE

Specification 001.010 identifies the following dependencies:
- 001.002
- 001.009
- Confirmed payment options in docs/PROJECT_OVERVIEW.md.

Inspect both child specifications and the project overview, and verify
their actual responsibilities, approval status, relevance and outputs.

Do not assume the provisional dependency descriptions in 001.010 are
authoritative. Use the actual approved specifications and repository
implementation as the source of truth.

Before implementation, confirm:
1. Whether each dependency is mandatory or informational.
2. Whether each mandatory prerequisite has been approved.
3. Whether the relevant UI foundation, shared components, cart
   presentation and order information are available.
4. Which payment methods are actually confirmed by authoritative
   project documentation.
5. Whether each confirmed method is also supported by the approved
   visual references.
6. Whether any dependency conflict or missing prerequisite blocks all
   or part of implementation.
If a mandatory dependency is unapproved, unavailable or materially
unclear, stop the affected implementation and report the blocker. Do not
invent a substitute contract or silently bypass the dependency.
3. PROJECT RE-ORIENTATION
Before making changes, read:
1. AGENTS.md
2. docs/AI_WORKFLOW_RULES.md
3. docs/PROJECT_OVERVIEW.md
4. docs/ARCHITECTURE.md
5. docs/UI_CONTEXT.md
6. docs/CODING_STANDARDS.md
7. docs/PROGRESS_TRACKER.md
8. docs/specs/README.md
9. docs/specs/INDEX.md
10. The applicable parent-unit plan.
11. The complete approved child specification: 001.010 ---
    Checkout and Payment Screens UI.
12. The dependency specification 001.002.
13. The dependency specification 001.009.
Confirm that the parent plan and child specification are approved and
that this prompt authorizes the current assignment.

If a required document is missing, has not been approved, or conflicts
with a higher-priority project-owner decision, stop and report the
issue.

Do not modify the approved specification or silently change its
requirements. If a specification defect, contradiction or missing
requirement is discovered, document it and request clarification before
proceeding with affected work.

The approved specification contains open questions. Check whether each
question has been resolved by approved visual references, existing
approved specifications, authoritative project documentation or an
explicit project-owner decision. If an unresolved question materially
affects the screen design, displayed content, provider availability or
implementation scope, do not guess; report it and pause the affected
work for clarification.
4. REPOSITORY AND GIT INSPECTION
Before modifying anything:
1. Inspect the current Git branch.
2. Run git status.
3. Identify staged, modified and untracked files.
4. Inspect recent commit history.
5. Inspect configured Git remotes.
6. Identify the current branch's upstream, if any.
7. Determine whether unrelated changes exist.
8. Inspect the existing implementation and relevant checkout, cart,
   address, delivery, payment-method and shared UI components.
9. Inspect existing tests and test conventions.
Preserve all existing user changes.

Do not reset, discard, overwrite or revert unrelated changes.

Do not assume the repository is clean.

Branch management

Use the existing approved Git workflow.

The project uses two long-lived branches:
- main --- stable, accepted project work.
- develop --- ongoing implementation across sequential
  specifications.
All normal specification implementation takes place on develop.

Do not create a new branch for each child specification.

Do not switch branches without authorization. If the current branch is
not the expected working branch, report the discrepancy and follow the
project's documented branch workflow rather than switching
automatically.

Commit and push progressively only when explicitly authorized.

Merge develop into main at appropriate project milestones after
verification and project-owner acceptance.

Do not force-push or rewrite shared history.
5. ASSIGNMENT REVIEW
After reviewing the documentation and repository:
1. Read every functional requirement in 001.010.
2. Read every acceptance criterion.
3. Read the complete UI and visual deconstruction requirements.
4. Identify what has already been implemented.
5. Identify incomplete or missing requirements.
6. Identify implementation defects.
7. Identify existing tests and relevant reusable components.
8. Identify conflicts between the specification, visual references,
   design system and current code.
9. Confirm which mock data is permitted and how it must be identified.
10. Confirm which payment methods are supported by authoritative
    project documentation and approved references.
11. Prepare a concise implementation and verification plan.
Do not rebuild working components simply because you would implement
them differently.

Preserve existing code when it satisfies the approved requirements.

If a requirement is ambiguous or requires an unapproved architectural,
design-system, dependency, provider, address-field, delivery-policy,
order-summary or payment-status decision, stop and request clarification
for the affected work.

Do not expand the assignment to resolve unrelated defects.
6. VISUAL REFERENCE INSPECTION
Visual deconstruction materials are the primary references for the
intended visual composition of this sub-unit.

Inspect the following existing directories before implementing UI
components:
- visual_representation/FIRST_SCREEN/
- visual_representation/SECOND_SCREEN/
- visual_representation/THIRD_SCREEN/
- visual_representation/FOUTH_SCREEN/
Verify the actual directory names in the repository. In particular,
check whether FOUTH_SCREEN is the actual directory name or whether the
project contains a differently spelled name. Do not rename or modify
reference directories without authorization.

These are the reference-directory locations specified for this
assignment. Do not assume that a new CHECKOUT, PAYMENT or other
sub-unit-specific reference directory exists, and do not create a new
reference-directory requirement.

Inspect all supplied materials in the directories, including relevant
images, annotations, diagrams and written deconstruction notes.

Establish how the references relate to one another. Do not assume that
each directory represents an independent application screen.

6.1 Visual interpretation and authority

Apply the following authority:
- Visual deconstruction materials define the intended visual
  composition, layout, positioning, hierarchy, proportions and
  relationships between components.
- docs/UI_CONTEXT.md governs colours, typography, spacing, design
  tokens, component styling and approved reusable UI patterns.
- docs/ARCHITECTURE.md governs technical structure and
  implementation boundaries.
- docs/CODING_STANDARDS.md governs code quality and implementation
  conventions.
- The approved functional requirements define what this sub-unit is
  permitted to implement.
The implementation must satisfy both the visual references and the
project design-system requirements.

6.2 Visual implementation rules
1. Reproduce the intended visual experience as closely as reasonably
   possible while respecting the design system.
2. Reuse existing project components and design tokens wherever
   applicable.
3. Do not introduce new visual styles, branding decisions or design
   patterns without approval.
4. Do not invent missing visual details, address fields, delivery
   policies, provider availability, payment instructions, order
   information, prices, fees, transaction data or payment-status
   semantics.
5. Where references and design-system rules appear inconsistent,
   document the conflict and request clarification before making an
   implementation decision.
6. Where references are incomplete or ambiguous, record the missing
   information as an open question rather than making unsupported
   assumptions.
7. Maintain visual consistency across the supplied references and the
   existing Fresh Freeze application UI.
8. Compare the rendered implementation against the relevant references
   during verification.
9. Do not treat a visual reference as authorization to implement
   functionality outside this specification.
If the supplied visual materials are missing or inaccessible, report
that limitation. Do not claim visual-reference compliance without
inspecting the references.
7. IMPLEMENTATION RULES
Implement only the approved scope of specification 001.010.

Follow:
- The established Flutter architecture.
- The approved design system.
- The supplied visual deconstruction materials.
- The coding standards.
- The dependency restrictions.
- The testing requirements.
7.1 Required presentation

The Checkout and Payment Screens UI must implement the applicable
requirements in the approved specification, including:

Checkout address:
- Present an address summary using only fields supported by approved
  visual references or confirmed project documentation.
- Use clearly identified mock data where visual content is required.
- Do not imply that an address has been validated or saved.

Delivery information:
- Present delivery-zone information where required by the approved
  references and supported by confirmed project inputs.
- Present delivery-window information where required by the approved
  references and supported by confirmed project inputs.
- Do not imply live availability checks, validation or reservation.

Order summary:
- Present approved product/package information available from the
  approved cart presentation and project references.
- Display quantities, prices, line amounts or summary rows only where
  required by approved references and supported by confirmed inputs.
- Clearly identify sample values as mock/sample data.
- Do not calculate or confirm final payable totals.
- Do not invent delivery fees, taxes, discounts, surcharges or other
  summary rows.

Payment methods:
- Present bank transfer only if confirmed by authoritative project
  documentation and supported by approved references.
- Present Paystack only if confirmed by authoritative project
  documentation and supported by approved references.
- Present Flutterwave only if confirmed by authoritative project
  documentation and supported by approved references.
- Do not present an unconfirmed provider as an available payment
  option.
- If the references show selection, reproduce the visual selection
  state without initiating a transaction or persisting a real choice.
- Do not invent bank account details, provider instructions, logos,
  credentials or payment-specific information.

Payment status:
- Present illustrative payment-status examples only where supported
  by approved references.
- Any sample status must be visibly illustrative/mock.
- Never imply that a real transaction occurred or that a payment was
  verified, successful, failed or pending in a live system.

Responsive presentation:
- Support relevant screen sizes, content lengths and scrolling in
  accordance with the existing project conventions and approved
  references.

Use the approved visual references to determine the actual composition
and component arrangement. Do not assume a layout that is not supported
by the references or approved design system.

7.2 Presentation-only boundaries

This specification implements checkout and payment presentation. It
does not implement checkout operations, order placement or transaction
behaviour.

The following boundaries apply:

Area: Address summary
Permitted: Display supported address fields using clearly identified
mock data.
Excluded: Address validation, saving, editing, persistence, live
customer data retrieval or delivery eligibility decisions.

Area: Delivery zone/window
Permitted: Display approved delivery-zone and delivery-window
information using clearly identified mock data where needed.
Excluded: Live availability checks, scheduling, reservation,
validation, delivery booking or policy enforcement.

Area: Order summary
Permitted: Display approved cart/product/package information and
reference-supported sample amounts.
Excluded: Cart mutation, pricing calculations, recalculations,
authoritative final totals, fees, taxes, discounts or unapproved
charges.

Area: Payment methods
Permitted: Display only confirmed and visually approved payment
options. Show selection affordances or selected visual states only
where supported by approved references.
Excluded: Payment initiation, provider SDKs, provider checkout flows,
payment authorization, capture, settlement, persistence or provider
communication.

Area: Bank transfer
Permitted: Show only the approved visual representation and
non-sensitive illustrative content supported by the references.
Excluded: Real bank details, transfer instructions not explicitly
approved, transfer verification, reconciliation or payment-reference
generation.

Area: Payment status
Permitted: Display approved illustrative/mock status examples.
Excluded: Real transaction status, verification, polling, callbacks,
webhooks, receipts or transaction-state changes.

Area: Continuation/payment action
Permitted: Display an action control only if present in approved
references, using the specified non-operational visual state.
Excluded: Order submission, navigation into a provider flow, payment
initiation or any transaction action.

Area: Data and integration
Permitted: Clearly identified mock presentation data.
Excluded: API calls, backend communication, real customer/payment
data, production business operations or persistence.

7.3 General implementation rules
- Use reusable components where appropriate.
- Keep widgets focused on presentation.
- Keep application logic outside presentation widgets where required
  by the architecture.
- Avoid unnecessary dependencies.
- Do not add payment-provider packages or SDKs.
- Avoid duplicated code.
- Maintain null safety.
- Handle asynchronous operations correctly where applicable.
- Avoid unnecessary rebuilds.
- Maintain accessibility and responsive behaviour.
- Preserve existing application conventions.
- Do not introduce unapproved architectural changes.
7.4 Unit 001 restrictions

During Unit 001:
- Use mock data only where required for visual presentation.
- Clearly identify mock data and illustrative payment states.
- Do not implement real API integration.
- Do not introduce backend communication.
- Do not introduce production business operations.
- Do not implement order placement, payment initiation, payment
  processing, transfer verification or transaction-status handling.
- Do not integrate payment-provider SDKs.
- Do not calculate or confirm final payable totals.
- Do not persist checkout information or payment-method selections.
- Do not prematurely implement future specifications.
If additional work is necessary but outside the approved scope, report
it instead of implementing it.
8. DATA AND API REQUIREMENTS
Mock data may be used only for visual presentation and must be clearly
identified.

Permitted sample presentation data may include only information
supported by approved references or authoritative project documentation,
such as:
- Address fields.
- Delivery-zone and delivery-window labels.
- Product/package names and images/placeholders available from approved
  project information.
- Displayed quantities and prices where supported.
- Reference-supported line amounts and order-summary rows.
- Confirmed payment-method labels and approved visual assets.
- Approved illustrative payment-status labels.
Requirements:
1. Do not use real customer addresses, payment credentials, bank
   account details or transaction records as mock content.
2. Do not present sample monetary values as authoritative or final
   payable amounts.
3. Do not invent address fields, delivery policies, delivery fees,
   taxes, discounts, surcharges or pricing rules.
4. Do not invent payment-provider availability, bank-transfer
   instructions, provider capabilities or payment-status semantics.
5. Do not generate fake transaction IDs, payment references, receipts
   or bank details.
6. Use approved placeholders or omit unsupported optional information.
7. Inspect existing project data and documentation before introducing
   mock presentation data.
8. Do not introduce real API integration or backend communication.
9. Do not implement order placement, payment processing, verification,
   transaction-state handling or persistence.
Any missing data contract, field, policy, provider confirmation or
configuration must be recorded as an open question or blocker.
9. TESTING AND VERIFICATION
Testing is mandatory.

Run the checks relevant to the specification.

At minimum, run:

flutter analyze

flutter test

Also perform appropriate widget, integration or manual verification
where required and supported by the project.

For UI assignments, verify the actual rendered application where
possible.

Do not rely exclusively on compilation or static analysis to claim UI
correctness.

9.1 Verification requirements

For every acceptance criterion:
- Identify the criterion.
- Identify the implementation satisfying it.
- Identify how it was tested or verified.
- Record the actual result.
- Include relevant evidence.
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

9.2 Visual and interaction verification

For the Checkout and Payment Screens UI:
1. Verify the address summary against the approved visual references
   and confirm that only supported fields are displayed.
2. Verify delivery-zone and delivery-window presentation where
   required, and confirm that no live validation or reservation is
   implied.
3. Verify the order summary uses approved product/package information
   and clearly identified sample values.
4. Verify that no final payable amount is calculated or represented as
   authoritative.
5. Verify each displayed payment method against authoritative project
   documentation and approved visual references.
6. Verify that no unconfirmed payment provider is presented as
   available.
7. If payment selection is shown, verify that it is visual-only and
   does not initiate a transaction or persist a real selection.
8. Verify illustrative payment statuses are supported by references,
   clearly marked as mock and not connected to real transaction state.
9. Verify any continuation/payment action is non-operational.
10. Verify that no payment-provider SDK, API call, backend communication
    or payment processing has been introduced.
11. Verify responsive layouts, scrolling and content overflow on
    relevant screen sizes.
12. Compare the rendered UI with the supplied visual deconstruction
    materials.
Record any visual or interaction differences that cannot be resolved
without an unapproved decision.
10. PROGRESS TRACKER UPDATES
The authoritative tracker is:

docs/PROGRESS_TRACKER.md

Update the tracker as part of the assignment when authorized by this
prompt.

Update rules

At the beginning of implementation:
- Record specification 001.010 as In Progress.
- Update the current assignment information if necessary.
- Preserve existing tracker structure and historical information.
During implementation:
- Record meaningful progress.
- Record blockers.
- Keep the tracker consistent with actual implementation.
After implementation:
- Record files created or modified.
- Record tests and static-analysis results.
- Record acceptance-criteria verification.
- Record outstanding issues.
If implementation is finished but verification or project-owner
acceptance is pending, use the status that accurately reflects the
project's established tracker conventions, such as:

Needs Verification

Only mark the specification:

Completed

after:
1. All mandatory requirements are implemented.
2. All applicable acceptance criteria are verified.
3. Required tests pass.
4. No unresolved blocking issues remain.
5. The project owner explicitly accepts the work.
Do not mark a specification Completed merely because its implementation
or tests are finished.

Do not modify unrelated tracker entries.

Preserve the existing tracker format and historical information.

If the tracker conflicts with the actual repository or approved
specification, report the discrepancy before changing it.
11. GIT COMMIT AND GITHUB PUSH PROCESS
Git operations must be deliberate and traceable.

Before committing
1. Review all changed files.
2. Review the complete diff.
3. Confirm that changes belong to specification 001.010.
4. Check for secrets, credentials and sensitive files.
5. Run the required tests.
6. Run static analysis.
7. Confirm that the progress tracker accurately reflects the current
   status.
Commit rules

Only commit when the project owner has authorized committing.

Use descriptive commit messages.

Preferred format:

type(specification): concise description

Example:

feat(001.010): implement checkout and payment screen presentation

Push rules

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
Important

A commit does not mean the specification is complete.

A successful push does not mean the specification is complete.

A pull request does not mean the specification is accepted.

Only the project owner can accept completed work.

If commit or push authorization has not been provided, leave changes
uncommitted and unpushed.
12. COMPLETION REPORT
At the end of the assignment, provide a structured report.

A. Assignment information
- Specification ID: 001.010
- Specification title: Checkout and Payment Screens UI
- Parent unit: 001 --- Overall Application UI
- Implementation status:
B. Implementation summary

Explain what was implemented, corrected or verified.

C. Visual reference review

Report:
- Reference directories inspected.
- Actual directory names found in the repository.
- Files or visual materials reviewed.
- How the references relate to the implemented checkout and payment
  presentation and states.
- Any missing, ambiguous or conflicting visual information.
- Whether visual comparison was performed.
D. Files changed

List:
- Files created.
- Files modified.
- Files deleted, if explicitly authorized.
Explain the purpose of significant changes.

E. Dependencies

Report:
- Whether dependency 001.002 and 001.009 were inspected.
- Their verified responsibilities.
- Their approval status.
- Whether each dependency was mandatory or informational for this
  assignment.
- Whether `docs/PROJECT_OVERVIEW.md` confirms bank transfer, Paystack
  and/or Flutterwave as supported payment options.
- Which confirmed payment options were also supported by the approved
  visual references and displayed.
- Any dependency conflict or missing prerequisite.
- Any dependencies added, removed or changed.
- Dependency versions changed, if applicable.
If none, explicitly state that no dependencies changed.

F. Testing results

Report:
- flutter analyze result.
- flutter test result.
- Other tests performed.
- Manual emulator/device verification performed.
- Visual-reference comparison performed.
- Address-summary verification.
- Delivery-zone and delivery-window verification.
- Order-summary and mock-value verification.
- Payment-method availability and presentation verification.
- Payment-selection non-operational verification, if applicable.
- Illustrative payment-status verification, if applicable.
- Continuation/payment action non-operational verification, if
  applicable.
- Responsive layout and overflow verification.
- Known failures or limitations.
G. Acceptance criteria

Include every applicable acceptance criterion from the approved
specification.
Use the actual acceptance criteria in the approved specification if its
contents differ from this summary. Do not omit criteria.

| Acceptance Criterion | Result | Verification Evidence |
|---|---|---|
| AC-001 | PASS/FAIL/etc. | Evidence |
| AC-002 | PASS/FAIL/etc. | Evidence |
| AC-003 | PASS/FAIL/etc. | Evidence |
| AC-004 | PASS/FAIL/etc. | Evidence |
| AC-005 | PASS/FAIL/etc. | Evidence |
| AC-006 | PASS/FAIL/etc. | Evidence |
| AC-007 | PASS/FAIL/etc. | Evidence |
| AC-008 | PASS/FAIL/etc. | Evidence |
| AC-009 | PASS/FAIL/etc. | Evidence |
| AC-010 | PASS/FAIL/etc. | Evidence |

H. Progress tracker

Report:
- Whether the tracker was updated.
- Which entries changed.
- The final specification status.
I. Git and GitHub

Report:
- Current branch.
- Changed files.
- Commit created, if authorized.
- Commit hash, if applicable.
- Push result, if authorized.
- Remote branch, if applicable.
J. Outstanding issues

List unresolved issues, blockers and unverified requirements.

K. Project-owner action

Clearly state whether the work is:
- Awaiting verification.
- Awaiting project-owner review.
- Ready for acceptance.
- Blocked.
Do not claim project-owner acceptance.
13. IMPORTANT RESTRICTIONS
Never:
- Implement an unapproved specification.
- Implement another child specification as part of this assignment.
- Skip mandatory SDD approval checks.
- Expand the approved scope without permission.
- Invent API contracts.
- Introduce real API integration during Unit 001.
- Introduce backend communication or production business operations.
- Change approved architecture without authorization.
- Change the approved design system without permission.
- Invent missing visual details, address fields, delivery policies,
  provider availability, payment instructions, order-summary fields,
  prices, fees, taxes, discounts, surcharges, bank details, transaction
  identifiers, payment-status semantics or transaction rules.
- Treat visual references as authorization for additional
  functionality.
- Implement order placement, payment initiation, payment processing,
  provider SDK integration, bank-transfer verification, transaction
  handling, final-total calculation or payment persistence.
- Use real customer or payment information as mock data.
- Overwrite unrelated user work.
- Hide test failures.
- Claim verification without evidence.
- Mark work Completed without project-owner acceptance.
- Commit or push without explicit authorization.
- Force-push or rewrite shared Git history without permission.
- Falsify progress tracker information.
- Continue through a blocking ambiguity by guessing.
14. FINAL EXECUTION INSTRUCTION
Execute the current assignment for specification 001.010 ---
Checkout and Payment Screens UI only.

Start by reading the project documentation, approved parent plan,
approved child specification and dependency specifications.

Inspect the actual repository, Git state, existing implementation and
supplied visual references before making changes.

Verify all required approvals and dependency gates. The project owner
has approved and authorized this specification; confirm that the
repository documentation reflects that approval and report any
discrepancy.

Identify existing work and prepare a focused implementation plan.

Implement only missing or incorrect requirements within the approved
scope.

Follow the visual deconstruction materials and centralized design-system
rules.

Implement the approved checkout address summary, delivery-zone and
delivery-window presentation, order summary, confirmed payment-method
presentation, supported visual selection states, illustrative payment
statuses and responsive layout only to the extent required by the
approved references and verified project inputs.

Display bank transfer, Paystack or Flutterwave only when each option is
confirmed by authoritative project documentation and supported by the
approved visual references. Do not assume that all three are available.

Use clearly identified mock data only where permitted. Do not invent
address fields, delivery policies, order-summary rows, fees, taxes,
discounts, provider instructions, bank details, payment references or
transaction data.

Keep all checkout and payment content presentation-only. Do not
implement order placement, payment initiation or processing, provider
SDKs, bank-transfer verification, transaction-status handling, final
total calculations, API integration, backend communication or
persistence.

Resolve or report any specification open question that materially
affects implementation. Do not guess or expand the approved scope.

Verify every acceptance criterion using actual evidence.

Run the required tests and static analysis.

Update the progress tracker accurately.

Follow all Git and GitHub authorization rules. Do not commit or push
unless separately authorized by the project owner.

When finished, provide the complete completion report.

Stop after specification 001.010.

Wait for the project owner's review and next instruction before starting
another specification.