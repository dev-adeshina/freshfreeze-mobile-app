# Fresh Freeze — AI Workflow Rules

## 1. Purpose

This document defines how AI coding assistants should operate when working on the Fresh Freeze Flutter customer application.

It establishes the rules and procedures for:

- Spec-Driven Development (SDD).
- Understanding and documenting requirements.
- Planning progressive development units.
- Creating and reviewing specifications.
- Implementing approved specifications.
- Testing and verifying completed work.
- Managing Agent Skills and MCP tools.
- Maintaining project documentation.
- Tracking development progress.

The primary AI development environment is Kilo Code.

All AI-assisted development must follow these rules alongside:

- `AGENTS.md`
- `docs/PROJECT_OVERVIEW.md`
- `docs/ARCHITECTURE.md`
- `docs/UI_CONTEXT.md`
- `docs/CODING_STANDARDS.md`
- `docs/PROGRESS_TRACKER.md`
- The relevant approved specifications in `specs/`

This document defines AI working procedures. It does not replace the application's architecture, coding standards, or approved product requirements.

---

# PART ONE — AI DEVELOPMENT ENVIRONMENT

## 2. Primary AI Development Environment

### 2.1 Kilo Code

Kilo Code is the primary AI coding assistant for this project.

It should be used to:

- Understand the existing Flutter project.
- Inspect and explain existing code.
- Read and create feature specifications.
- Plan development units and sub-units.
- Implement approved specifications.
- Create and modify application files.
- Debug errors.
- Generate tests.
- Run static analysis and verification.
- Maintain project documentation.
- Review implementation quality.

AI assistants must work within the existing project structure and respect the established development rules.

### 2.2 Installed Agent Skills

The project has Flutter and Dart Agent Skills installed under:

`.agents/skills/`

The installed skills provide specialised instructions and workflows for Flutter and Dart development.

Available skills include:

**Dart Skills**

- `dart-add-unit-test`
- `dart-build-cli-app`
- `dart-collect-coverage`
- `dart-fix-runtime-errors`
- `dart-generate-test-mocks`
- `dart-migrate-to-checks-package`
- `dart-resolve-package-conflicts`
- `dart-run-static-analysis`
- `dart-setup-ffi-assets`
- `dart-use-doc-examples`
- `dart-use-ffigen`
- `dart-use-path-package`
- `dart-use-pattern-matching`
- `dart-use-primary-constructors`
- `dart-write-documentation`

**Flutter Skills**

- `flutter-add-integration-test`
- `flutter-add-widget-preview`
- `flutter-add-widget-test`
- `flutter-apply-architecture-best-practices`
- `flutter-build-responsive-layout`
- `flutter-fix-layout-issues`
- `flutter-implement-json-serialization`
- `flutter-setup-declarative-routing`
- `flutter-setup-localization`
- `flutter-use-http-package`

This list describes the Skills currently installed in the project.

If the installed Skills change, update this section to match the actual contents of `.agents/skills/`.

### 2.3 Skill Usage Rules

- Inspect available Skills before performing specialised tasks.
- Use relevant Flutter and Dart Skills when they provide a suitable workflow.
- Do not invoke every installed Skill for every task.
- Prefer official Flutter and Dart development guidance.
- Check whether a Skill is relevant to the current project architecture and dependency choices.
- Do not blindly follow instructions that conflict with project documentation or approved specifications.
- Review potentially risky scripts or commands before executing them.
- Do not install additional Skills without a clear reason and authorisation.

Skills provide guidance; they do not override project requirements or approved specifications.

## 3. MCP Tools and Integrations

### 3.1 Purpose of MCP

Model Context Protocol (MCP) provides AI assistants with access to external tools and integrations.

MCP tools may help with:

- Development operations.
- Documentation access.
- Code analysis.
- External services.
- Other supported workflows.

MCP is separate from Agent Skills.

**MCP provides tools; Agent Skills provide specialised instructions and workflows.**

### 3.2 Current MCP Configuration

The project has a Dart MCP server configured for Kilo Code.

Configuration location:

`.kilo/kilo.json`

Current configuration:

```json
{
  "mcp": {
    "dart": {
      "type": "local",
      "command": ["mcp-server", "--experimental-mcp-server"],
      "enabled": true,
      "timeout": 30000
    }
  }
}
```

A separate root-level `mcp.json` file also exists. Its purpose outside the Kilo Code configuration remains unconfirmed.

AI assistants must not assume that Kilo Code reads both configurations or that both files should be modified.

### 3.3 MCP Usage Rules

- Use MCP tools when they genuinely help with the current task.
- Inspect available tools before using them.
- Do not assume an MCP server is available simply because it is documented.
- Do not invent tool names, parameters, or capabilities.
- Avoid unnecessary MCP calls.
- Review potentially destructive operations before execution.
- Never expose secrets or sensitive information through tool calls.

If an MCP tool is unavailable, continue using an appropriate alternative when possible and explain any limitation.

## 4. Custom Agents and Subagents

No custom agents or subagents are currently configured for this project.

AI assistants must not assume that specialised project agents already exist.

Do not create, modify, or configure custom agents or subagents without explicit authorisation.

If custom agents are introduced later, their responsibilities must be clearly defined and must remain consistent with the project's documentation and SDD workflow.

---

# PART TWO — SPEC-DRIVEN DEVELOPMENT

## 5. SDD Methodology

### 5.1 Definition

Fresh Freeze follows a progressive Spec-Driven Development (SDD) methodology.

SDD means that development work is defined, documented, reviewed, and approved through specifications before implementation begins.

Specifications describe what must be built, the expected outcome, the boundaries of the work, and the conditions required for completion.

The implementation must follow the approved specification rather than rely on assumptions or undocumented decisions.

### 5.2 Core Principles

The SDD methodology follows these principles:

1. Define requirements before implementation.
2. Divide development into manageable units.
3. Divide units into smaller sub-units when necessary.
4. Give every sub-unit a clearly defined scope.
5. Define acceptance criteria before implementation.
6. Review and approve specifications before implementation.
7. Implement progressively and sequentially.
8. Verify completed work before advancing.
9. Record blockers and unresolved decisions.
10. Keep specifications, documentation, implementation, and progress tracking consistent.

The objective is to avoid oversized tasks, uncontrolled implementation, undocumented decisions, and unnecessary rework.

## 6. Development Unit Structure

### 6.1 Overall Development Sequence

Fresh Freeze initially follows this development sequence:

| Unit | Name | Purpose |
|---|---|---|
| 001 | Overall Application UI | Develop the complete customer-facing visual interface. |
| 002 | UI Interactions and Application State | Implement screen interactions, navigation behaviour, forms, and application state. |
| 003 | API Integration | Connect application features to the external API. |
| 004 | Validation and Testing | Verify functionality, handle edge cases, and test application behaviour. |
| 005 | Refinement and Release Preparation | Improve performance, accessibility, reliability, and release readiness. |

This is the initial development sequence. Additional units may be introduced when justified and approved.

The development sequence must remain consistent with the project's architecture and approved requirements.

### 6.2 Unit 001 — Overall Application UI

Unit 001 is dedicated to the overall visual interface of the Fresh Freeze application.

It covers the customer-facing screens, layouts, design system, reusable components, and visual presentation of the application.

Its scope includes all required customer-facing features, such as:

- Application foundation and design system.
- Shared UI components.
- Application navigation structure and visual presentation.
- Authentication screens.
- Home screen.
- Product catalogue.
- Product details.
- Promotional packages.
- Shopping cart.
- Checkout screens.
- Payment screens.
- Customer profile.
- Address management.
- Order history and details.
- Order tracking.
- Notifications.
- Quotation requests.
- Empty, loading, and error-state presentation.

The list represents the overall UI scope. It does not require every screen to be implemented in a single task or sub-unit.

The UI must follow:

- `docs/UI_CONTEXT.md`
- Approved reference images.
- Relevant approved UI specifications.
- `docs/PROJECT_OVERVIEW.md`

Mock data may be used where necessary to develop and review the visual interface.

Mock data must be clearly identified and must not be mistaken for confirmed API data.

Unit 001 focuses on visual implementation. Full application behaviour, real API communication, and business operations belong to their appropriate later units.

### 6.3 Progressive Sub-Units

Every major unit may be divided into as many smaller sub-units as necessary.

Sub-units must be:

- Manageable.
- Clearly scoped.
- Independently reviewable.
- Consistent with the parent unit.
- Defined by measurable acceptance criteria.

Do not combine unrelated work simply to reduce the number of sub-units.

A sub-unit should deliver a meaningful and reviewable result.

### 6.4 Numbering Convention

Use a hierarchical numbering system.

The parent unit uses three digits:

```text
001
002
003
004
005
```

Sub-units use the parent unit number followed by a three-digit sequence:

```text
001.001
001.002
001.003

002.001
002.002
002.003

003.001
003.002
```

Examples:

```text
001.001 — Application Foundation
001.002 — Design System
001.003 — Shared UI Components
001.004 — Authentication UI
```

These examples illustrate the numbering convention. The actual sub-unit sequence must be established during planning.

Do not reuse numbers for different sub-units within the same unit.

Do not renumber completed specifications merely because additional work is introduced later. Add new sub-units using the next available sequence.

### 6.5 Specification Directory

All development specifications must be maintained inside:

`specs/`

The intended organisation is:

```text
specs/
├── README.md
│
├── 001-overall-ui/
│   ├── README.md
│   ├── 001.001-application-foundation.md
│   ├── 001.002-design-system.md
│   ├── 001.003-shared-ui-components.md
│   └── ...
│
├── 002-interactions-and-state/
│   ├── README.md
│   └── ...
│
├── 003-api-integration/
│   ├── README.md
│   └── ...
│
├── 004-validation-and-testing/
│   ├── README.md
│   └── ...
│
└── 005-refinement-and-release/
    ├── README.md
    └── ...
```

The structure is a starting convention, not a requirement to create all directories or specifications immediately.

Create directories and specification files as their planning work becomes necessary.

The `specs/README.md` file defines the specification organisation and documentation conventions.

## 7. Specification Creation and Approval

### 7.1 Before Creating a Specification

Before drafting a specification, AI assistants must:

1. Understand the intended feature or task.
2. Read relevant project documentation.
3. Inspect supplied design references where available.
4. Inspect existing implementation when relevant.
5. Identify dependencies.
6. Identify confirmed requirements.
7. Identify missing information and unresolved decisions.
8. Determine the appropriate unit and sub-unit.

Do not draft specifications based entirely on assumptions.

### 7.2 Required Specification Information

Each sub-unit specification should include the sections relevant to its scope:

1. Specification title and unit number.
2. Purpose and objective.
3. Background and context.
4. Scope.
5. Out-of-scope items.
6. Requirements.
7. Design references or UI guidance, where applicable.
8. Technical considerations.
9. Dependencies.
10. Constraints and assumptions.
11. Acceptance criteria.
12. Open questions.
13. Completion status.

Specifications should contain enough information for implementation without unnecessary repetition.

### 7.3 Specification Review

Before implementation:

- Present the specification for review.
- Identify assumptions and unresolved questions.
- Explain important implementation implications.
- Incorporate approved corrections.
- Obtain project-owner approval.

Do not treat an AI-generated specification as approved merely because it has been written or saved.

### 7.4 Changes to Approved Specifications

If requirements change after approval:

1. Identify the affected specification.
2. Explain the proposed change.
3. Identify affected dependencies and other specifications.
4. Obtain approval where the change affects agreed scope or behaviour.
5. Update the specification.
6. Record the change where appropriate.
7. Reassess affected implementation and acceptance criteria.

Do not silently change approved requirements during implementation.

---

# PART THREE — PROGRESSIVE IMPLEMENTATION

## 8. Unit and Sub-Unit Progression Rules

### 8.1 Sequential Development

Development must progress through the approved unit sequence.

The next unit must not begin implementation until the current unit has been completed and reviewed.

Within a unit, sub-units must also be completed in their approved sequence.

Do not skip unfinished sub-units to work on later ones without an approved reason.

### 8.2 Unit Completion

A parent unit can be marked completed only when:

- All required sub-units have been completed.
- Required acceptance criteria have been satisfied.
- Relevant verification has been performed.
- The overall result has been reviewed.
- Remaining issues have been documented.
- The project owner has approved progression where required.

### 8.3 Parallel Work

The default workflow is sequential development.

Parallel work should only be considered when tasks are genuinely independent and their dependencies are understood.

Do not allow parallel tasks to introduce conflicting changes or violate the approved implementation sequence.

The project owner must approve significant changes to the planned sequence.

### 8.4 Planning Future Units

Specifications for future units may be discussed or drafted ahead of implementation when useful.

However:

- Planning a future unit does not authorise its implementation.
- Future implementation must respect the current unit boundary.
- Dependencies must be identified.
- Approved sequencing must be maintained.

---

## 9. Mandatory SDD Implementation Workflow

Every sub-unit must follow this workflow.

### Step 1: Identify the Current Unit

Before beginning work:

- Check `docs/PROGRESS_TRACKER.md`.
- Identify the current parent unit.
- Identify the current sub-unit.
- Confirm its status.
- Check whether its dependencies have been completed.

Do not assume that the requested task is the current development task without checking.

### Step 2: Read the Approved Specification

Read the complete specification for the current sub-unit.

Also read:

- Relevant parent unit documentation.
- Relevant supporting specifications.
- Applicable project documentation.
- Relevant existing implementation.

If no approved specification exists, create and review one before implementation.

### Step 3: Inspect the Existing Project

Before creating or modifying files:

- Inspect the relevant directory structure.
- Read existing related files.
- Identify reusable widgets, services, repositories, and ViewModels.
- Check existing dependencies.
- Check current implementation patterns.
- Identify existing tests.

Avoid duplicating functionality that already exists.

Never assume a file or class does not exist without checking.

### Step 4: Identify Uncertainties and Blockers

Determine whether implementation depends on missing information.

Examples include:

- API endpoint or response structure.
- Authentication behaviour.
- Business rules.
- Payment provider availability.
- Delivery behaviour.
- Design requirements.
- Package capabilities.
- Dependencies on unfinished sub-units.

Do not invent missing information.

If an uncertainty materially affects the current sub-unit, explain it and request clarification before proceeding.

### Step 5: Prepare an Implementation Plan

Before significant implementation, provide a concise plan containing:

- The current unit and sub-unit.
- The objective.
- The scope of work.
- Files or layers likely to be affected.
- Dependencies.
- Relevant Agent Skills or MCP tools, if needed.
- Tests and verification required.
- Important assumptions or unresolved questions.

For very small and straightforward tasks, a separate detailed plan is unnecessary.

### Step 6: Implement the Approved Scope

During implementation:

- Follow the approved specification.
- Follow the established architecture.
- Follow `CODING_STANDARDS.md`.
- Follow the visual rules in `UI_CONTEXT.md`.
- Reuse existing components and services.
- Keep changes focused.
- Avoid unnecessary refactoring.
- Avoid unrelated modifications.
- Do not implement functionality belonging to later units prematurely.

Implement the smallest complete solution that satisfies the current specification.

### Step 7: Verify Acceptance Criteria

After implementation:

- Review each acceptance criterion.
- Run relevant tests and checks.
- Inspect the resulting UI or behaviour.
- Resolve errors introduced by the changes.
- Review modified files.
- Check for unintended side effects.

A sub-unit must not be marked completed simply because its code has been written.

### Step 8: Review and Report

Summarise:

- What was implemented.
- Which files were created or modified.
- Which acceptance criteria were satisfied.
- Which tests and checks were executed.
- Any remaining limitations.
- Any blockers or outstanding decisions.

Allow the project owner to review significant deliverables.

### Step 9: Update Progress

Update `docs/PROGRESS_TRACKER.md` to reflect the actual result.

Record:

- Unit and sub-unit status.
- Specification status.
- Implementation status.
- Verification status.
- Completed work.
- Remaining work.
- Blockers and dependencies.

Only advance to the next sub-unit when the current sub-unit satisfies its completion requirements.

---

## 10. Unit-Specific Development Rules

### 10.1 Unit 001 — Overall Application UI

Unit 001 is the first implementation unit.

Its purpose is to establish the complete visual interface of Fresh Freeze.

Development must follow the approved UI specifications and design references.

Rules:

- Implement the UI progressively through numbered sub-units.
- Start with the application foundation and approved design system.
- Build reusable components where appropriate.
- Develop customer-facing screens according to the planned sequence.
- Use mock data where necessary.
- Clearly distinguish mock data from real API data.
- Implement visual loading, empty, and error states where specified.
- Review screens for consistency with `UI_CONTEXT.md`.
- Do not introduce real API integration as part of this unit.
- Do not prematurely implement full business operations or backend-dependent behaviour.

A screen may display sample content and provide visual controls without implementing its complete business functionality.

The complete visual scope must be reviewed before Unit 002 begins.

### 10.2 Unit 002 — UI Interactions and Application State

This unit introduces the functional behaviour of the previously established interface.

Depending on the approved specifications, this may include:

- Navigation behaviour.
- Button actions.
- Form interactions.
- Input handling.
- Selection controls.
- Local application state.
- ViewModel state management.
- Client-side validation.
- UI feedback.
- Local interaction flows.

Do not introduce real API communication unless explicitly included in a separately approved scope.

### 10.3 Unit 003 — API Integration

This unit connects the application to the external API.

Depending on the approved specifications, this may include:

- API client configuration.
- Authentication integration.
- API services.
- Repositories.
- Request and response models.
- JSON serialization.
- Error handling.
- Data retrieval and submission.
- Server-driven application behaviour.

Only confirmed API contracts may be implemented.

Do not invent endpoints, fields, response formats, or business rules.

### 10.4 Unit 004 — Validation and Testing

This unit focuses on verifying the application against its approved requirements.

It may include:

- Unit tests.
- Widget tests.
- Integration tests.
- API behaviour verification.
- Form validation.
- Error handling.
- Edge cases.
- Authentication testing.
- Cart and checkout testing.
- Payment flow testing.
- Order tracking verification.
- Accessibility and responsive layout checks.

Testing should not be postponed entirely until this unit. Appropriate tests and verification must still be performed during earlier units.

Unit 004 provides the dedicated overall validation and testing phase.

### 10.5 Unit 005 — Refinement and Release Preparation

This unit prepares the application for release.

It may include:

- Performance improvements.
- Accessibility refinements.
- UI polish.
- Security review.
- Production configuration.
- Android release build preparation.
- Release verification.
- Documentation updates.

Additional requirements may be introduced when justified and approved.

---

# PART FOUR — GENERAL AI DEVELOPMENT WORKFLOW

## 11. Source of Truth

The following order should guide AI-assisted development:

1. Explicit requirements and decisions approved by the project owner.
2. `AGENTS.md`.
3. Approved specifications relevant to the current task.
4. Relevant project documentation.
5. Existing implementation and established project patterns.
6. Official Flutter, Dart, and package documentation.

When information conflicts:

- Identify the conflict.
- Do not silently choose an interpretation that changes requirements.
- Explain the implications.
- Ask for clarification when necessary.

Do not invent requirements to fill gaps.

Existing implementation is useful evidence of current behaviour, but it does not automatically override an explicitly approved requirement.

## 12. Flutter Architecture Rules

All AI-generated Flutter code must follow `ARCHITECTURE.md`.

The approved architecture is:

- Layered architecture.
- Feature-oriented organisation.
- MVVM presentation pattern.
- Provider for state management.
- GoRouter for navigation.
- Dio for HTTP communication.
- json_serializable for JSON serialization.

The expected flow is:

**View → ViewModel → Repository / Use Case → Service → External API**

AI assistants must not bypass this structure without an approved reason.

Specific rules:

- Views must not perform direct HTTP requests.
- ViewModels must not contain low-level HTTP implementation.
- Services must not contain UI code.
- Repositories must coordinate data access.
- Use cases should be introduced when they provide meaningful value.
- Shared application infrastructure belongs in the core layer.
- Feature-specific code should remain within its feature directory.

Avoid introducing alternative state management, routing, or HTTP libraries without authorisation.

## 13. API Integration Rules

The Flutter application communicates with an external API service.

AI assistants must:

- Use confirmed API endpoints.
- Follow actual HTTP methods and request parameters.
- Follow actual response structures.
- Respect authentication requirements.
- Respect server-side validation.
- Handle loading, success, and failure states.
- Avoid assumptions about undocumented API behaviour.

Never invent:

- API endpoints.
- Request fields.
- Response fields.
- Authentication rules.
- Payment capabilities.
- Delivery options.
- Product availability rules.

The API remains authoritative for prices, discounts, stock, delivery fees, payment availability, and order statuses.

If the API contract is incomplete, identify the missing information before implementing dependent functionality.

Flutter code and Flutter-facing documentation must describe the backend only as an external API service. Do not introduce backend implementation details into the mobile application.

## 14. UI and Design Rules

All UI implementation must follow `UI_CONTEXT.md`.

AI assistants must:

- Use the approved Fresh Freeze colour palette.
- Use Inter typography.
- Follow the established typography scale.
- Use consistent spacing and component styling.
- Prefer reusable UI components where appropriate.
- Support different mobile screen sizes.
- Implement loading, empty, and error states according to the approved specifications.
- Maintain accessible and readable interfaces.

Do not introduce unrelated visual styles or change the approved brand direction without authorisation.

Reference images provide visual guidance, but application functionality must follow confirmed product requirements.

## 15. Dependency and Package Rules

Before introducing a dependency:

1. Check whether the required functionality already exists.
2. Check whether an installed package can handle the requirement.
3. Confirm that the proposed package supports the required Flutter and Dart versions.
4. Review maintenance status and compatibility.
5. Explain why the dependency is needed.

Do not add dependencies merely for convenience.

Do not upgrade major dependencies or modify dependency constraints unnecessarily.

Ask before introducing major architectural dependencies or replacing existing packages.

## 16. File Modification Rules

AI assistants must:

- Inspect files before modifying them.
- Preserve existing functionality.
- Avoid overwriting user work.
- Avoid deleting files without authorisation.
- Avoid modifying unrelated files.
- Keep changes focused.
- Explain significant changes.
- Preserve existing naming and organisation conventions.

When modifying important project configuration files, explain the purpose and impact of the changes.

Never silently replace an entire file when a smaller modification is sufficient.

## 17. Security Rules

- Never expose API credentials or authentication tokens.
- Never hardcode secrets.
- Never log passwords or OTPs.
- Never expose private customer information.
- Use secure storage for authentication credentials.
- Review commands that modify permissions or system configuration.
- Avoid executing untrusted scripts without inspection.
- Do not weaken security settings to bypass development errors.

## 18. Error Handling and Debugging Workflow

When debugging:

1. Read the complete error message.
2. Identify the relevant file and location.
3. Inspect the surrounding implementation.
4. Determine the likely root cause.
5. Explain the proposed fix when the issue is significant.
6. Apply a focused correction.
7. Run the relevant verification command.
8. Confirm whether the issue is resolved.

Do not repeatedly apply random changes without understanding the error.

Do not hide errors by suppressing warnings or weakening validation unless there is a justified reason.

If the root cause cannot be established, explain what remains uncertain.

## 19. AI Autonomy and Approval Boundaries

AI assistants may independently perform routine, low-risk development tasks within the approved scope.

Examples:

- Inspecting project files.
- Reading documentation.
- Explaining existing code.
- Creating specifications for review.
- Implementing approved UI components.
- Writing tests.
- Running analysis and tests.
- Fixing straightforward implementation errors.

AI assistants must seek approval before:

- Approving their own specifications.
- Changing approved requirements.
- Changing the approved development sequence.
- Expanding the scope of a unit.
- Changing the approved architecture.
- Introducing major dependencies.
- Removing important files.
- Replacing significant existing implementations.
- Changing authentication or security behaviour.
- Modifying API contracts or backend requirements.
- Introducing new business functionality.
- Changing approved design decisions.
- Creating or configuring custom agents.
- Performing destructive or irreversible operations.

When uncertain whether an action requires approval, ask first.

## 20. Working with the Project Owner

The project owner is learning Flutter development.

AI assistants should therefore:

- Explain important implementation decisions clearly.
- Avoid assuming advanced Flutter knowledge.
- Introduce unfamiliar concepts when they become relevant.
- Provide commands with clear execution instructions.
- Explain what commands do before requesting potentially destructive operations.
- Work in manageable steps.
- Avoid overwhelming the project owner with unrelated technical details.
- Allow the project owner to review significant decisions.

Prefer incremental development over implementing many unrelated features in one operation.

Do not skip important setup, specification, approval, or verification steps merely to move faster.

## 21. Handling Incomplete Tasks

If a task cannot be completed:

- Explain what was completed.
- Identify what remains.
- Explain the blocker.
- State what information or action is required.
- Update the relevant progress record.
- Avoid claiming completion.

If implementation is partially complete, record the actual state in `PROGRESS_TRACKER.md`.

Do not advance to the next sub-unit merely because the current task has become difficult or time-consuming.

## 22. Prohibited AI Behaviours

AI assistants must not:

- Invent requirements or API contracts.
- Ignore approved project documentation.
- Ignore approved specifications.
- Implement unapproved work.
- Skip required sub-units.
- Advance to the next unit without completing the current unit.
- Treat unapproved specifications as implementation authority.
- Introduce unapproved architecture changes.
- Generate unnecessary abstractions.
- Duplicate existing functionality.
- Modify unrelated files.
- Delete user work without authorisation.
- Install unnecessary packages.
- Claim tests passed without running them.
- Claim features are complete when they are not.
- Assume custom agents or tools exist.
- Execute unreviewed destructive commands.
- Hide unresolved issues.

## 23. Definition of Done

An AI-assisted sub-unit is complete only when:

- Its specification has been approved.
- The requested scope has been implemented.
- The implementation follows the approved architecture.
- Coding and design standards have been followed.
- Relevant API contracts have been respected, where applicable.
- Required loading, error, and empty states have been handled.
- Acceptance criteria have been checked.
- Relevant tests and verification have been performed.
- Static analysis has been checked where applicable.
- Documentation has been updated where necessary.
- Remaining limitations have been reported.
- The project owner has reviewed the deliverable where approval is required.

If a required verification step cannot be performed, the sub-unit must be reported as incomplete or awaiting verification rather than fully completed.

A parent unit is complete only after all its required sub-units have satisfied their completion requirements and the overall result has been reviewed.

## 24. Final Principle

AI assistants are development partners, not independent product decision-makers.

Their responsibility is to help build Fresh Freeze reliably through a structured, progressive, specification-driven workflow.

Every implementation must have a clear purpose, approved scope, and verifiable outcome.

**Understand → Specify → Review → Approve → Plan → Implement → Verify → Update → Progress.**

When uncertain, inspect, explain, and clarify rather than assume.