# Unit 002 — Documentation and Git Reconciliation Audit

## Objective

Perform a documentation and Git-state reconciliation for Unit 002 following the completed read-only implementation audit.

The purpose is to establish an accurate source of truth across:

- Approved Unit 002 parent specification.
- Individual Unit 002 child specifications.
- Requirement amendments and implementation decisions.
- Dependency specifications from Unit 001.
- Implementation progress tracker.
- Actual repository implementation.
- Current Git working-tree and commit state.

This is a **read-only task**.

Do not implement application features, modify source code, edit specifications, update trackers, create files, commit, or push.

## 1. Inspect Git State

Inspect the current repository state.

Report:

1. Current branch.
2. Current commit hash and message.
3. Whether the working tree is clean or contains uncommitted changes.
4. Modified tracked files.
5. Untracked files.
6. Staged and unstaged changes.
7. Existing changes related to 002.002, 002.003, and 002.004.
8. Whether the 002.004 implementation changes are committed or remain uncommitted.
9. Any conflicts or suspicious overlaps between existing changes and documentation.

Do not discard, reset, stash, amend, or overwrite any existing changes.

Preserve all existing work.

## 2. Reconcile Unit 002 Specifications

Inspect the Unit 002 parent specification and all three relevant child specifications:

- 002.002 — Authentication Form Interactions.
- 002.003 — Home and Catalogue Browsing State.
- 002.004 — Product Details and Selection State.

For each specification, report:

- File path.
- Current document version, if available.
- Approval status.
- Whether the specification matches the approved decisions recorded in the project documentation.
- Any missing, duplicated, conflicting, or outdated requirements.
- Whether its acceptance criteria accurately reflect the intended implementation.
- Whether its implementation status matches the repository evidence.

Do not assume a specification is approved merely because it exists.

Keep approval status separate from implementation status.

## 3. Reconcile 002.003 Behavioural Decisions

The earlier review established behavioural decisions for 002.003, but the latest audit reports that Q-001–Q-005 remain open and no amendment file exists.

Inspect the repository to determine whether these decisions have been formally recorded anywhere.

The decisions to check are:

### Search
- Search product names.
- Search product descriptions/details.
- Search category names where available.
- Trim leading and trailing spaces.
- Use case-insensitive partial matching.
- An empty query displays the normal catalogue.

### Filtering
- Use only filter controls and options already defined in approved UI and supporting requirements.
- Do not invent filter types, options, ranges, or defaults.
- Do not implement unsupported availability filtering.
- Report filter controls that lack confirmed data fields or behaviour.

### Sorting
- Use only sorting options supported by approved UI and existing data.
- Where supported, include name A–Z, price low-to-high, and price high-to-low.
- Preserve original catalogue order by default.
- Do not infer missing prices or invent sorting options.

### Clear Filters
- Reset filter selections only.
- Preserve category selection, search query, and sort selection.
- Restore documented filter defaults.

### Catalogue Presentation
Distinguish:
- Genuine loading state.
- Loaded catalogue with no products.
- No matching results after search/category/filter selections.
- Loaded catalogue with matching products.

Do not introduce artificial loading delays or API calls.

**Important:** These decisions must not be treated as formally approved repository requirements unless their approval and documentation can be verified.

Report:
1. Which decisions are already recorded.
2. Which are missing.
3. Which conflict with the current 002.003 specification.
4. Which require formal approval or an amendment.
5. The exact documentation locations that should be reconciled.

Do not create the amendment or change the specification during this audit.

## 4. Reconcile 002.002

Inspect the approved specification and compare it with the implementation audit findings.

Pay particular attention to:

- Phone-number validation.
- Empty-submit feedback.
- OTP input behaviour.
- Resend behaviour.
- Countdown implementation and expiry.
- Screen and route integration.
- Tests and acceptance criteria.

Identify whether the outstanding work is an implementation gap, a specification ambiguity, a missing test, or a dependency issue.

Do not invent phone-number formatting rules, OTP length, resend duration, or authentication behaviour.

## 5. Reconcile 002.004

Inspect the approved specification and compare it with the existing implementation.

Separate the following:

### Independently implementable functionality
- Product option selection.
- Selected-option feedback.
- Quantity increase/decrease.
- Minimum quantity of one.
- Quantity preservation when changing valid options.
- Existing validation and tests.

### Blocked functionality
- Suggested-item navigation where the application has no approved product-details route or product identifier.

Check whether the existing option data is supported by approved UI and project data.

Report any discrepancy between the current implementation and approved requirements.

Do not create routes, invent product identifiers, or modify the implementation.

## 6. Verify Unit 001 Dependencies

Inspect the dependency specifications relevant to these children.

At minimum, verify:

- 001.004 — Authentication Requirements.
- 001.005 — Relevant Home/Catalogue Requirements.
- 001.006 — Relevant Catalogue/Product Requirements.
- 001.007 — Product Details Requirements.

For each dependency, report:

- Existing file path.
- Current approval status.
- Whether it is complete and available.
- Whether the corresponding Unit 002 child is relying on it.
- Any implementation decision that cannot be validated until the dependency is approved.

Do not treat drafted or pending-review dependencies as approved.

## 7. Reconcile the Progress Tracker

Inspect the progress tracker and compare its records with the actual repository state.

For 002.002, 002.003, and 002.004, report:

- Current recorded status.
- Actual implementation evidence.
- Implemented requirements.
- Partially implemented requirements.
- Unimplemented requirements.
- Blocked requirements.
- Tests completed and outstanding.
- Whether the current tracker status is accurate.

Identify stale or misleading records.

Do not update the tracker during this audit.

Recommend the precise status each child should have, without marking any child Completed unless all required verification evidence exists.

## 8. Produce a Documentation Correction Plan

Provide a proposed correction plan, without applying it.

Organise the plan into:

1. Documentation that should remain unchanged.
2. Documentation that is outdated and needs correction.
3. Missing amendments that need to be formally recorded.
4. Dependency approval issues.
5. Tracker corrections.
6. Git-state issues requiring attention.

For every proposed correction, provide:

- Exact file path.
- Relevant section or requirement ID.
- Current issue.
- Recommended correction.
- Whether user approval is required before making the change.

Do not silently change approved requirements.

## 9. Required Final Report

Provide a structured report containing:

### A. Git State Summary
Current branch, commit, working-tree status, and uncommitted changes.

### B. Specification Reconciliation
A table showing each relevant specification, approval status, accuracy, and required action.

### C. 002.003 Decision Reconciliation
A requirement-by-requirement comparison of the behavioural decisions against repository documentation.

### D. Dependency Status
A table showing each dependency and its approval status.

### E. Implementation and Tracker Accuracy
A comparison of actual implementation evidence with recorded progress.

### F. Documentation Correction Plan
Exact files and changes recommended, without applying them.

### G. Outstanding Approval Decisions
List only decisions that genuinely require user approval or clarification.

### H. Recommended Next Steps
Give a safe, ordered sequence for reconciling documentation and continuing Unit 002.

## Strict Restrictions

- Read-only audit only.
- Do not modify application source code.
- Do not modify specifications or amendments.
- Do not update progress trackers.
- Do not create or delete files.
- Do not rename or move files.
- Do not stage or unstage changes.
- Do not stash, reset, revert, or discard Git changes.
- Do not commit or push.
- Do not start 002.005 or any later child.
- Do not invent requirements or approval decisions.
- Do not claim implementation completion without evidence.

Preserve all existing repository work.

The task is complete only when the reconciliation report identifies the actual documentation, approval, implementation, tracker, and Git-state discrepancies and provides a safe correction plan.