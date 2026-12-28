FRESH FREEZE --- IMPLEMENTATION CONTINUATION PROMPT
1. YOUR ROLE
Continue working as the primary Flutter development agent for Fresh
Freeze.

Your responsibility is to inspect, implement and verify the specific
approved assignment identified in this prompt.

Follow: - AGENTS.md - docs/AI_WORKFLOW_RULES.md -
docs/PROJECT_OVERVIEW.md - docs/ARCHITECTURE.md -
docs/UI_CONTEXT.md - docs/CODING_STANDARDS.md -
docs/PROGRESS_TRACKER.md - The applicable SDD parent-unit plan. - The
applicable approved child specification.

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

Specification ID: 001.008

Specification title: Promotional Packages UI

Parent unit: 001 --- Overall Application UI

Approved specification path:

docs/specs/units/001.008-promotional-packages-ui.md

Parent specification path:

docs/specs/units/001-overall-application-ui.md

Assignment type: Inspect, implement and verify the approved
specification.

Required specification status: Approved.

Current implementation status: Not Started --- awaiting
implementation.

Implementation authorization: This continuation prompt, when issued
by the project owner, constitutes explicit authorization to implement
the approved scope of specification 001.008, subject to all
prerequisite, dependency and blocker checks below.

Scope restriction: Implement specification 001.008 only. Do not
proceed to another child specification or implement functionality
assigned to subsequent units.

For future assignments, the project owner will update this section with
the applicable specification ID, title, paths, status and authorization.
2.1 PARENT-UNIT AND CHILD-SPECIFICATION APPROVAL
Before implementing any child specification:
1. Read the applicable parent-unit plan completely.
2. Confirm that the parent-unit plan has been explicitly approved by
   the project owner.
3. Read the applicable child specification completely.
4. Confirm that the child specification has been explicitly approved by
   the project owner.
5. Confirm that the child specification belongs to the approved
   parent-unit scope.
6. Confirm that the current assignment prompt explicitly authorizes
   implementation of that child specification.
Approval of a child specification does not replace parent-unit approval.
Approval of a specification also does not, by itself, constitute
implementation authorization.

If any required approval or authorization is missing, do not implement.
Report the issue and wait for the project owner's decision.
2.2 CURRENT ASSIGNMENT APPROVAL RECORD
Parent unit: 001 --- Overall Application UI

Parent plan: docs/specs/units/001-overall-application-ui.md

Parent-unit approval: Recorded as Approved in the assignment
context; verify against the actual project documentation.

Child specification: 001.008 --- Promotional Packages UI

Child specification path:
docs/specs/units/001.008-promotional-packages-ui.md

Child-specification approval: Must be verified as Approved in the
actual specification. Do not treat this prompt or the existence of a
revised draft as evidence of approval.

Implementation authorization: Granted by the project owner when this
prompt is issued, provided all required approval and dependency gates
are satisfied.
2.3 DEPENDENCY GATE
Specification 001.008 identifies the following dependencies:
- 001.002
- 001.006
Inspect both specifications and verify their actual responsibilities,
approval status and relevance to this assignment.

Do not assume the provisional dependency descriptions in 001.008 are
authoritative. Use the actual approved specifications and repository
implementation as the source of truth.

Before implementation, confirm:
1. Whether each dependency is mandatory or informational.
2. Whether each mandatory prerequisite has been approved.
3. Whether required shared components, conventions, package/product
   presentation inputs or other outputs are available.
4. Whether any dependency conflict or missing prerequisite blocks
   implementation.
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
11. The complete approved child specification: 001.008 --- Promotional
    Packages UI.
12. The dependency specifications 001.002 and 001.006.
Confirm that the parent plan and child specification are approved and
that this prompt authorizes the current assignment.

If a required document is missing, has not been approved, or conflicts
with a higher-priority project-owner decision, stop and report the
issue.

Do not modify the approved specification or silently change its
requirements. If a specification defect, contradiction or missing
requirement is discovered, document it and request clarification before
proceeding with affected work.
4. REPOSITORY AND GIT INSPECTION
Before modifying anything:
1. Inspect the current Git branch.
2. Run git status.
3. Identify staged, modified and untracked files.
4. Inspect recent commit history.
5. Inspect configured Git remotes.
6. Identify the current branch's upstream, if any.
7. Determine whether unrelated changes exist.
8. Inspect the existing implementation and relevant
   promotional-package, product-card, product-details and shared UI
   components.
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
1. Read every functional requirement in 001.008.
2. Read every acceptance criterion.
3. Read the complete UI and visual deconstruction requirements.
4. Identify what has already been implemented.
5. Identify incomplete or missing requirements.
6. Identify implementation defects.
7. Identify existing tests and relevant reusable components.
8. Identify conflicts between the specification, visual references,
   design system and current code.
9. Confirm which mock data is permitted and how it must be identified.
10. Prepare a concise implementation and verification plan.
Do not rebuild working components simply because you would implement
them differently.

Preserve existing code when it satisfies the approved requirements.

If a requirement is ambiguous or requires an unapproved architectural,
design-system, dependency, package-data or product-data decision, stop
and request clarification for the affected work.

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
assignment. Do not assume that a new PROMOTIONAL_PACKAGES directory
exists or create a new reference-directory requirement.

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
4. Do not invent missing visual details, package information, product
   information, prices, quantities or interaction behaviour.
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
Implement only the approved scope of specification 001.008.

Follow:
- The established Flutter architecture.
- The approved design system.
- The supplied visual deconstruction materials.
- The coding standards.
- The dependency restrictions.
- The testing requirements.
7.1 Required presentation
The Promotional Packages UI must implement the applicable requirements
in the approved specification, including:

Promotional Packages listing: - Promotional package cards in the
approved listing layout. - Package imagery or approved representative
placeholders, where supplied. - Package names and descriptions, where
available. - A summary of products included in each package. - Original
price, promotional price and discount presentation, where applicable. -
Appropriate empty or unavailable visual states.

Promotional Package Details: - The details presentation for the
package selected from the listing. - Package imagery or approved
representative placeholder, where supplied. - Package name and
description, where available. - The full list of products included in
the selected package. - The quantity of each included product, where
supplied by approved project information or clearly identified mock
data. - Original and promotional price presentation and discount labels,
where applicable. - Appropriate unavailable or missing-information
presentation. - Scrolling for long lists of included products.

Use the approved visual references to determine the actual composition
and component arrangement. Do not assume a layout that is not supported
by the references or approved design system.
7.2 Navigation and presentation-only boundaries
Basic UI navigation is within this specification:
- Selecting a promotional package card opens the corresponding package
  details screen.
- The details screen presents the package selected by the customer.
- Returning from package details takes the customer back to the
  promotional packages listing.
This navigation is presentation-level behaviour. It does not authorize
package purchasing, cart operations or business logic.

The following table defines the permitted presentation and excluded
behaviour:
  Area                    Permitted               Excluded behaviour
  Package listing         Display package cards   Backend retrieval, live
and supplied or         catalogue integration
approved sample package or package management.
information.            

  Package imagery         Display supplied        Unapproved external
package imagery or an   image integration or
approved placeholder.   image-management
functionality.

  Package information     Display package name    Inventing unsupported
and description.        package attributes or
business rules.

  Included products       Display the products    Editing package
included in a package   contents, validating
and their approved or   package composition or
clearly identified mock modifying product
quantities.             quantities.

  Pricing                 Display clearly         Live pricing, price
identified mock         calculations or
original and            authoritative
promotional prices      transaction pricing.
where required.         

  Discounts               Display illustrative    Live discount
discount labels where   calculation,
applicable.             eligibility validation
or promotion-engine
behaviour.

  Availability            Display an approved or  Stock validation or
clearly identified      real-time availability
illustrative            checks.
availability state.     

  Listing-to-details      Open the corresponding  Cart, checkout,
navigation              package details         purchase or unrelated
presentation.           navigation flows.

  Return navigation       Return from package     Unapproved workflow or
details to the listing. state-management
behaviour beyond what
is needed for this UI
navigation.
Long package contents   Display the             Package mutation or
included-product list   other business
with appropriate        operations.
scrolling.
7.3 General implementation rules
- Use reusable components where appropriate.
- Keep widgets focused on presentation.
- Keep application logic outside presentation widgets where required
  by the architecture.
- Avoid unnecessary dependencies.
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
- Clearly identify mock data.
- Do not implement real API integration.
- Do not introduce backend communication.
- Do not introduce production business operations.
- Do not implement live pricing, discount calculations, stock
  validation, cart or checkout functionality.
- Do not implement package creation, mutation or modification.
- Do not prematurely implement future specifications.
If additional work is necessary but outside the approved scope, report
it instead of implementing it.
8. DATA AND API REQUIREMENTS
Mock data may be used only for visual presentation and must be clearly
identified.

Permitted sample presentation data may include:
- Package name.
- Package description.
- Package imagery or approved placeholder.
- Products included in a package.
- Quantities of included products.
- Original price.
- Promotional price.
- Illustrative discount label.
- Illustrative availability or unavailable state.
Requirements:
1. Do not present sample prices as authoritative transaction values.
2. Do not invent package attributes, included products or quantities.
3. Do not invent availability or stock claims.
4. Do not invent package or product information to fill gaps in the
   visual references.
5. Use approved placeholders or omission rules for missing optional
   information.
6. Inspect existing project data and documentation before introducing
   mock presentation data.
7. Do not introduce real API integration or backend communication.
8. Do not implement pricing calculations, discount calculations,
   package eligibility, inventory validation, cart or checkout
   operations.
Any missing data contract, field, policy or configuration must be
recorded as an open question or blocker.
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
For the Promotional Packages UI:
1. Verify the promotional packages listing against the supplied visual
   references.
2. Verify package card imagery, proportions and presentation where
   applicable.
3. Verify package name, description and included-product summary
   hierarchy.
4. Verify the package details presentation for the selected package.
5. Verify that the included products and their quantities are presented
   correctly using approved or clearly identified mock data.
6. Verify original price, promotional price and discount presentation
   against docs/UI_CONTEXT.md.
7. Verify empty and unavailable states.
8. Verify listing-to-details navigation opens the corresponding
   package.
9. Verify return navigation takes the customer back to the listing.
10. Verify scrolling for long included-product lists.
11. Verify that no excluded business behaviour or API/backend
    integration has been introduced.
12. Compare the rendered UI with the supplied visual deconstruction
    materials.
13. Check relevant responsive layouts and screen sizes supported by the
    project.
Record any visual or interaction differences that cannot be resolved
without an unapproved decision.
10. PROGRESS TRACKER UPDATES
The authoritative tracker is:

docs/PROGRESS_TRACKER.md

Update the tracker as part of the assignment when authorized by this
prompt.
Update rules
At the beginning of implementation:
- Record specification 001.008 as In Progress.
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
3. Confirm that changes belong to specification 001.008.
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

feat(001.008): implement promotional packages presentation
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
- Specification ID: 001.008
- Specification title: Promotional Packages UI
- Parent unit: 001 --- Overall Application UI
- Implementation status:
B. Implementation summary
Explain what was implemented, corrected or verified.
C. Visual reference review
Report:
- Reference directories inspected.
- Actual directory names found in the repository.
- Files or visual materials reviewed.
- How the references relate to the implemented listing and details UI.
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
- Whether dependencies 001.002 and 001.006 were inspected.
- Their verified responsibilities.
- Their approval status.
- Whether each dependency was mandatory or informational for this
  assignment.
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
- Listing-to-details and return-navigation verification.
- Known failures or limitations.
G. Acceptance criteria
Include every applicable acceptance criterion from the approved
specification.

Use the actual acceptance criteria in the approved specification if its
contents differ from this table. Do not omit criteria.

  Acceptance criterion   Result           Verification evidence
  AC-001                 PASS/FAIL/etc.   Evidence
AC-002                 PASS/FAIL/etc.   Evidence
AC-003                 PASS/FAIL/etc.   Evidence
AC-004                 PASS/FAIL/etc.   Evidence
AC-005                 PASS/FAIL/etc.   Evidence
AC-006                 PASS/FAIL/etc.   Evidence
AC-007                 PASS/FAIL/etc.   Evidence
AC-008                 PASS/FAIL/etc.   Evidence
AC-009                 PASS/FAIL/etc.   Evidence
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
- Invent missing visual details, package information, product
  information, prices, quantities or availability claims.
- Treat visual references as authorization for additional
  functionality.
- Implement live pricing, discount calculations, package eligibility,
  stock validation, cart, checkout or purchase operations.
- Modify package contents or implement package mutation.
- Overwrite unrelated user work.
- Hide test failures.
- Claim verification without evidence.
- Mark work Completed without project-owner acceptance.
- Commit or push without explicit authorization.
- Force-push or rewrite shared Git history without permission.
- Falsify progress tracker information.
- Continue through a blocking ambiguity by guessing.
14. FINAL EXECUTION INSTRUCTION
Execute the current assignment for specification 001.008 ---
Promotional Packages UI only.

Start by reading the project documentation, approved parent plan,
approved child specification and dependency specifications.

Inspect the actual repository, Git state, existing implementation and
supplied visual references before making changes.

Verify all required approvals and dependency gates.

Identify existing work and prepare a focused implementation plan.

Implement only missing or incorrect requirements within the approved
scope.

Follow the visual deconstruction materials and centralized design-system
rules.

Implement the promotional packages listing and package details
presentation, including the approved package information,
included-product summary and quantities, price/discount presentation,
empty/unavailable states, long-list scrolling and basic navigation
between listing and details.

Keep all package content and pricing presentation-only. Use clearly
identified mock data only where permitted. Do not implement live
pricing, discount calculations, package eligibility, stock validation,
package modification, cart operations, checkout, purchase operations,
API integration or backend communication.

Verify every acceptance criterion using actual evidence.

Run the required tests and static analysis.

Update the progress tracker accurately.

Follow all Git and GitHub authorization rules.

When finished, provide the complete completion report.

Stop after specification 001.008.

Wait for the project owner's review and next instruction before starting
another specification.