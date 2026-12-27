# Fresh Freeze — Agent Instructions

## 1. Project Overview

Fresh Freeze is a Flutter mobile application for customers of the Fresh Freeze frozen-food platform.

The application provides a mobile interface through which customers can browse products, manage their cart, place orders, make payments, and access other customer services.

The mobile application communicates with an external backend through its documented REST API.

## 2. Project Boundaries

- This repository contains the Flutter mobile application.
- Keep all mobile application code within the Flutter project.
- Treat the backend as an external API service.
- Follow the API contract documented in this project.
- Do not implement backend functionality inside the Flutter application.
- Do not assume backend behaviour, API fields, or response formats that have not been confirmed.
- Clearly identify missing or uncertain API information before depending on it.

## 3. Documentation

Project documentation is maintained in the `docs/` directory.

Before implementing a feature, read the relevant documentation:

- `PROJECT_OVERVIEW.md` — Product purpose, scope, and features.
- `ARCHITECTURE.md` — Application architecture and project structure.
- `UI_CONTEXT.md` — Design direction, interface requirements, and user experience.
- `PROGRESS_TRACKER.md` — Implementation progress and outstanding work.
- `CODING_STANDARDS.md` — Code conventions and development practices.
- `AI_WORKFLOW_RULES.md` — Rules for AI-assisted development.

Feature specifications are maintained in the `specs/` directory.

Before implementing a unit or sub-unit, read its approved specification and any relevant supporting specifications.

Keep documentation consistent with approved requirements and the actual implementation. Update relevant documentation when an approved change affects it.

## 4. Spec-Driven Development

Fresh Freeze follows a progressive Spec-Driven Development (SDD) methodology.

All substantial application development must be organised into numbered units and smaller sub-units where necessary.

### 4.1 Development Units

The overall development sequence is:

| Unit | Development Phase |
|---|---|
| 001 | Overall Application UI |
| 002 | UI Interactions and Application State |
| 003 | API Integration |
| 004 | Validation and Testing |
| 005 | Refinement and Release Preparation |

This is the initial development sequence. Additional units may be introduced when justified and approved.

### 4.2 Progressive Sub-Units

Each major unit may contain as many smaller sub-units as necessary.

For example:

```text
specs/
├── README.md
├── 001-overall-ui/
│   ├── README.md
│   ├── 001.001-app-foundation.md
│   ├── 001.002-design-system.md
│   └── ...
├── 002-interactions-and-state/
├── 003-api-integration/
├── 004-validation-and-testing/
└── 005-refinement-and-release/
```

The actual sub-units must be planned and documented before implementation.

Do not force unrelated work into one sub-unit. Divide work into manageable, independently reviewable deliverables.

### 4.3 Mandatory SDD Rules

- Read the relevant specification before starting implementation.
- Follow the approved unit and sub-unit sequence.
- Implement only the scope of the current sub-unit.
- Do not silently introduce work belonging to a later unit.
- Follow approved acceptance criteria.
- Verify the current sub-unit before considering it complete.
- Update the progress tracker after meaningful progress.
- Record blockers, missing information, and dependencies.
- Obtain approval before changing approved requirements or significantly expanding scope.
- Do not mark a unit complete while any required sub-unit remains incomplete.

**Important:** Unit 001 is dedicated to the overall application UI. It may be divided into numerous sub-units, but the entire UI development phase must be completed and reviewed before Unit 002 begins.

### 4.4 Specification Authority

Approved specifications define the scope and expected behaviour of their corresponding implementation tasks.

If a specification conflicts with another approved project document:

- Identify the conflict.
- Explain its implications.
- Request clarification when necessary.
- Do not silently choose an interpretation that changes approved requirements.

Do not invent missing requirements to complete a specification or implementation.

## 5. Flutter Development Rules

- Use Flutter and Dart for application development.
- Follow the architecture documented in `ARCHITECTURE.md`.
- Write readable, maintainable, and appropriately structured code.
- Prefer reusable widgets and avoid unnecessary duplication.
- Keep presentation, application logic, and data access responsibilities appropriately separated.
- Use null safety and appropriate error handling.
- Avoid unnecessary dependencies.
- Do not introduce packages or architectural changes without explaining their purpose.
- Follow the existing project conventions unless an approved change is necessary.

## 6. API Integration Rules

- Treat the API documentation as the source of truth for API integration.
- Do not invent endpoints, request fields, response fields, or enum values.
- Do not assume that successful responses always have the same structure.
- Handle loading, empty, success, and failure states appropriately.
- Respect server-provided prices, totals, discounts, availability, and order information.
- Do not independently calculate authoritative checkout or payment amounts.
- Keep API credentials and sensitive configuration out of source control.
- Handle authentication tokens securely.
- Do not expose sensitive customer information in logs.

If an API requirement is unclear, identify the uncertainty and request clarification rather than silently making assumptions.

## 7. User Interface Rules

- Follow the approved design direction in `UI_CONTEXT.md`.
- Follow the relevant approved UI specifications.
- Prioritise usability, consistency, accessibility, and responsive layouts.
- Use reusable components where appropriate.
- Avoid introducing visual patterns that conflict with the established design.
- Do not change approved UI designs without explaining the reason.
- Ensure screens handle different device sizes and common loading or empty states.

## 8. Testing and Quality

- Write tests for important application logic.
- Add widget tests for important UI behaviour where appropriate.
- Run relevant tests after making changes.
- Run Dart formatting and static analysis.
- Address errors introduced by changes before considering a task complete.
- Do not claim that a test, build, or analysis succeeded unless it was actually run and verified.

A sub-unit must satisfy its specified acceptance criteria before it can be marked completed.

If required verification cannot be performed, report the limitation and leave the relevant work awaiting verification.

## 9. AI Development Environment

Kilo Code is the project's primary AI development environment.

The project may use:

- Agent instructions.
- Agent Skills.
- MCP servers.
- Custom agents and subagents.
- Project documentation.
- Feature specifications.

### Agent Skills

Skills provide specialised instructions and reusable workflows.

- Use relevant installed skills when their purpose matches the task.
- Read and follow a skill's instructions before applying it.
- Do not assume a skill is installed simply because it is mentioned in documentation.
- Review potentially risky instructions or scripts before executing them.

### MCP Servers

MCP servers provide access to external tools and integrations.

- Use only MCP servers and tools that are actually available.
- Do not assume a server or capability exists because it is mentioned in documentation.
- Do not connect, configure, or modify external integrations without authorisation.

### Custom Agents and Subagents

Custom agents and subagents may be introduced as the project evolves.

- Do not assume specialised agents or subagents are configured.
- Use available agents only when appropriate.
- Do not create new agents or modify agent configurations without authorisation.

## 10. AI Collaboration Workflow

When working on a task:

1. Understand the requested task and its scope.
2. Read the relevant project documentation.
3. Read the approved specification for the current unit or sub-unit.
4. Inspect the existing implementation and identify dependencies.
5. Identify uncertainties and blockers.
6. Explain the proposed approach when significant changes are involved.
7. Implement only the approved scope.
8. Verify the implementation against its acceptance criteria.
9. Update relevant documentation and the progress tracker.
10. Summarise what changed and identify any remaining work.

Do not make unrelated changes, rewrite working code unnecessarily, or introduce additional features without approval.

## 11. Important Instructions

- Follow the user's stated requirements and approved decisions.
- Do not make significant architectural or design decisions without explaining them.
- Do not delete or overwrite existing project work without permission.
- Do not modify project configuration unnecessarily.
- Ask for clarification when an important requirement cannot be determined.
- Prefer simple, reliable solutions over unnecessary complexity.
- Keep project documentation, specifications, and implementation aligned.
- Do not skip unit reviews or acceptance criteria to advance to the next unit.