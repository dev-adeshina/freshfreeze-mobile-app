# Fresh Freeze — Specification Guide

## 1. Purpose

The `specs/` directory contains the approved specifications that guide the development of the Fresh Freeze Flutter application.

Specifications define what needs to be built, why it is needed, what is included, and how completion will be verified.

This project follows a **Specification-Driven Development (SDD)** approach. Development work must be guided by an approved specification rather than informal assumptions.

This document explains how specifications are organised, written, reviewed, approved, implemented, and tracked.

## 2. Overall Development Structure

The application development process is divided into five major units.

| Unit | Name | Focus |
|---|---|---|
| 001 | Overall Application UI | Design and build the complete application interface. |
| 002 | UI Interactions and Application State | Implement navigation behaviour, forms, interactions, and client-side state. |
| 003 | API Integration | Connect the application to the external API service. |
| 004 | Validation and Testing | Perform comprehensive application testing and verification. |
| 005 | Refinement and Release Preparation | Address remaining issues and prepare the application for release. |

These units represent the overall development sequence.

Each major unit can be divided into smaller sub-units to keep development manageable and independently reviewable.

## 3. Unit and Sub-Unit Numbering

Use hierarchical numbering to identify every unit and sub-unit.

- Major units use three digits: `001`, `002`, `003`.
- Sub-units use the parent unit number followed by another three-digit number: `001.001`, `001.002`, `001.003`.

Example:

```text
Unit 001 — Overall Application UI
    001.001 — Application Foundation and Theme
    001.002 — Shared UI Components
    001.003 — Authentication Screens
    001.004 — Home Screen
    001.005 — Product Catalogue Screens
```

The number identifies the development sequence, not the importance of a feature.

Sub-units must be completed in their defined sequence unless the project owner explicitly approves a change.

Do not renumber completed specifications.

## 4. Unit 001 — Overall Application UI

Unit 001 covers the visual development of the entire customer-facing application.

It is not limited to one feature or screen.

Its scope includes:

- Application foundation and visual theme.
- Shared UI components.
- Authentication screens.
- Home screen.
- Product catalogue and product details.
- Promotional packages.
- Cart.
- Checkout and payment screens.
- Customer profile.
- Address management screens.
- Orders and order details.
- Status-based order tracking.
- Notifications.
- Quotation requests.
- Loading, empty, and error-state designs.

Unit 001 is UI-first.

During this unit:
- Use mock or sample data where necessary.
- Clearly identify mock data.
- Focus on visual accuracy, layout, responsiveness, and reusable components.
- Build the screens and their visual presentation.
- Do not implement real API integration.
- Do not assume that displaying a control means its complete business functionality has been implemented.

Each screen or group of related screens should be assigned to an appropriately sized sub-unit.

## 5. Specification Directory Structure

Organise specifications by their major development unit.

Recommended structure:

```text
specs/
├── README.md
│
├── 001-overall-application-ui/
│   ├── UNIT_OVERVIEW.md
│   ├── 001.001-application-foundation-and-theme.md
│   ├── 001.002-shared-ui-components.md
│   └── ...
│
├── 002-ui-interactions-and-application-state/
│   ├── UNIT_OVERVIEW.md
│   └── ...
│
├── 003-api-integration/
│   ├── UNIT_OVERVIEW.md
│   └── ...
│
├── 004-validation-and-testing/
│   ├── UNIT_OVERVIEW.md
│   └── ...
│
└── 005-refinement-and-release-preparation/
    ├── UNIT_OVERVIEW.md
    └── ...
```

Each major unit should have a `UNIT_OVERVIEW.md` describing its objectives, overall scope, planned sub-units, dependencies, and completion requirements.

Each sub-unit must have its own specification file.

The actual sub-unit breakdown should be determined during planning rather than assumed in advance.

## 6. Required Specification Contents

Every sub-unit specification must contain the following sections:

### 6.1 Identification
- Unit and sub-unit number.
- Specification title.
- Current status.
- Creation date and last updated date.

### 6.2 Purpose and Objectives
Explain why the sub-unit exists and what it is expected to achieve.

### 6.3 Context
Describe the relevant application features, existing decisions, and related documentation.

### 6.4 Scope
Clearly identify:
- What is included.
- What is excluded.
- What must not be implemented during this sub-unit.

### 6.5 Requirements
List the specific functional, visual, or technical requirements applicable to the sub-unit.

### 6.6 UI References and Guidance
Where applicable, identify the relevant reference images, design decisions, approved colours, typography, layouts, and reusable components.

### 6.7 Technical Considerations
Describe relevant architecture, project structure, dependencies, implementation constraints, and technical expectations.

### 6.8 Dependencies
Identify any earlier units, sub-units, approved documents, or external requirements that must be available first.

### 6.9 Constraints and Assumptions
Document known limitations and assumptions.

Unconfirmed assumptions must be identified and resolved or explicitly approved before implementation depends on them.

### 6.10 Acceptance Criteria
Provide clear, specific, and verifiable conditions that must be satisfied before the sub-unit can be marked Completed.

### 6.11 Open Questions
Record unresolved questions that could affect implementation or acceptance.

### 6.12 Completion Status
Record the current state of the specification and its implementation.

## 7. Specification Review and Approval

Specifications must follow this process:

1. The AI drafts the specification.
2. The project owner reviews it.
3. The project owner requests corrections or clarification where necessary.
4. The AI revises the specification.
5. The project owner explicitly approves the specification.
6. Implementation may begin only after approval.

The AI must never approve its own specification.

A drafted or reviewed specification is not automatically approved.

## 8. Specification Statuses

Use the following statuses consistently.

| Status | Meaning |
|---|---|
| Draft | The specification is being prepared. |
| In Review | The specification is awaiting project owner review. |
| Approved | The project owner has approved the specification. |
| In Progress | Implementation has started. |
| Blocked | Work cannot proceed because of an unresolved dependency or issue. |
| Completed | Implementation satisfies the acceptance criteria and has been verified. |
| Deferred | The project owner has postponed the work. |

A specification must not be marked Completed merely because its document has been written or approved.

Completion requires implementation, acceptance criteria verification, and an updated progress tracker.

## 9. Development and Completion Rules

The following rules are mandatory:

1. Read the relevant specification before starting implementation.
2. Implement only the scope covered by the approved specification.
3. Do not skip sub-units.
4. Complete and review the current sub-unit before moving to the next one.
5. Do not begin implementing a new major unit until the current major unit has been completed and reviewed.
6. Future units may be planned and specified in advance, but must not be implemented ahead of the agreed sequence.
7. Do not introduce unapproved features, dependencies, architectural changes, or business rules.
8. If requirements are unclear, ask the project owner before making consequential assumptions.
9. If implementation reveals a necessary specification change, stop the affected work and obtain approval for the change.
10. Update `PROGRESS_TRACKER.md` whenever specification or implementation progress changes.

Testing and verification should happen throughout development. Unit 004 provides the dedicated overall validation and testing phase; it does not mean testing should be postponed until then.

## 10. Unit-Specific Boundaries

### Unit 001 — Overall Application UI
Focus on the complete visual interface. Use clearly identified mock data where needed. No real API integration.

### Unit 002 — UI Interactions and Application State
Implement screen interactions, navigation behaviour, forms, local state, ViewModels, and client-side validation as specified. Do not introduce real API integration unless explicitly approved.

### Unit 003 — API Integration
Connect approved application features to the external API service. Follow the documented API contracts and existing architecture.

### Unit 004 — Validation and Testing
Perform comprehensive verification, including relevant unit, widget, integration, and end-to-end testing.

### Unit 005 — Refinement and Release Preparation
Address approved refinements, resolve remaining release issues, and prepare the application for its intended release.

## 11. Keeping Documentation in Sync

The specifications must remain consistent with:

- `AGENTS.md`
- `AI_WORKFLOW_RULES.md`
- `PROJECT_OVERVIEW.md`
- `ARCHITECTURE.md`
- `UI_CONTEXT.md`
- `CODING_STANDARDS.md`
- `PROGRESS_TRACKER.md`

If an approved requirement changes, update the relevant specification and obtain project owner approval before implementing the change.

The progress tracker must accurately reflect specification approval, implementation progress, blockers, and completion.

## 12. Final Principle

Every development task must have a clear purpose, an approved scope, and verifiable acceptance criteria.

Follow this sequence:

**Understand → Specify → Review → Approve → Plan → Implement → Verify → Update → Progress**

The objective is to build Fresh Freeze in small, controlled, reviewable steps while keeping the application consistent with the approved requirements and architecture.