# Fresh Freeze — Coding Standards

## 1. Purpose

This document defines the coding standards and development conventions for the Fresh Freeze Flutter customer application.

All application code should follow these standards to maintain:

- Readability and consistency.
- Maintainability.
- Separation of responsibilities.
- Reusability where appropriate.
- Testability.
- Reliability.
- Consistent API integration.

These standards apply to both manually written code and AI-generated code.

If a proposed implementation conflicts with the architecture defined in `ARCHITECTURE.md`, the architecture document takes precedence unless an intentional architectural change is approved.

## 2. General Development Principles

Follow these principles throughout development:

1. Prefer simple, readable code over unnecessary abstraction.
2. Follow Dart and Flutter conventions.
3. Keep classes and methods focused on clear responsibilities.
4. Avoid duplicated business and presentation logic.
5. Reuse existing components and utilities where appropriate.
6. Avoid unnecessary dependencies.
7. Do not introduce architectural complexity without a clear benefit.
8. Handle loading, success, empty, and error states.
9. Write testable code.
10. Keep changes focused on the requested feature.
11. Handle asynchronous operations and resource lifecycles carefully.
12. Prefer predictable and maintainable implementations over clever shortcuts.

Do not implement functionality that is outside the confirmed application scope without approval.

## 3. Dart Language Standards

### 3.1 Naming Conventions

Follow standard Dart naming conventions.

| Element | Convention | Example |
|---|---|---|
| Classes | UpperCamelCase | `ProductRepository` |
| Enums | UpperCamelCase | `OrderStatus` |
| Variables | lowerCamelCase | `productName` |
| Methods | lowerCamelCase | `fetchProducts()` |
| Parameters | lowerCamelCase | `productId` |
| Constants | lowerCamelCase | `defaultPageSize` |
| Files | snake_case | `product_repository.dart` |
| Folders | snake_case | `product_details/` |

Use descriptive names that communicate purpose.

Avoid unclear abbreviations and unnecessarily short names.

### 3.2 Type Safety

- Use explicit types where they improve clarity.
- Avoid unnecessary use of `dynamic`.
- Avoid disabling type checking.
- Use nullable types intentionally.
- Handle nullable values safely.
- Prefer immutable values when possible.
- Use `final` for variables that are not reassigned.
- Use `const` for compile-time constants and immutable widgets where possible.

Avoid force-unwrapping nullable values with `!` unless non-nullability is guaranteed and clear from the surrounding logic.

### 3.3 Functions and Methods

- Keep functions focused on one responsibility.
- Prefer small, understandable methods.
- Use descriptive method names.
- Avoid excessive positional parameters.
- Use named parameters when they improve readability.
- Return meaningful values.
- Avoid deeply nested conditional logic.
- Handle asynchronous operations explicitly.
- Avoid blocking the UI thread with expensive synchronous work.

### 3.4 Comments

Comments should explain intent, constraints, or non-obvious decisions.

Do not add comments that simply repeat what the code already expresses.

Use documentation comments (`///`) for public APIs where useful.

Remove outdated comments when changing implementation.

## 4. Flutter Widget Standards

### 4.1 Widget Structure

- Prefer small, focused widgets.
- Extract reusable UI elements into separate widgets.
- Avoid excessively large `build()` methods.
- Separate presentation from application and data logic.
- Keep feature-specific widgets within their feature directory.
- Place genuinely shared widgets in the shared UI directory.

### 4.2 Stateless and Stateful Widgets

Use `StatelessWidget` when a widget does not manage its own mutable local state.

Use `StatefulWidget` when local UI state or lifecycle management is required.

Do not use `StatefulWidget` as a substitute for application state management.

### 4.3 Build Methods

- Keep `build()` methods focused on rendering UI.
- Avoid API requests inside `build()`.
- Avoid expensive computations inside `build()`.
- Avoid modifying application state during widget construction.
- Extract complex widget trees into smaller widgets.
- Use `const` constructors where appropriate.

### 4.4 UI Consistency

Follow the design system defined in `UI_CONTEXT.md`.

- Use centralized theme colours.
- Use centralized typography.
- Follow approved component styling.
- Maintain consistent spacing and alignment.
- Use reusable buttons, fields, cards, and status indicators.
- Support different mobile screen sizes.
- Respect device safe areas.
- Avoid hardcoded styling when an existing theme or shared component is available.

Do not introduce new brand colours, typography, or component styles without approval.

## 5. Architecture and Code Organisation

Follow the layered, feature-oriented MVVM architecture defined in `ARCHITECTURE.md`.

The main application layers are:

- Core.
- Data.
- Domain.
- UI.

### 5.1 Core Layer

The core layer contains application-wide functionality.

Examples:

- Configuration.
- Constants.
- Network infrastructure.
- Exceptions.
- Routing.
- Theme.
- Shared utilities.

Core code should not depend on individual feature screens.

### 5.2 Data Layer

The data layer manages external data access and data coordination.

It contains:

- Data models.
- API services.
- Repositories.
- Serialization and deserialization.

Services handle communication with the external API.

Repositories coordinate data access and expose operations to the rest of the application.

### 5.3 Domain Layer

The domain layer contains application-specific business concepts and reusable operations that benefit from separation from infrastructure.

It may contain:

- Domain models.
- Use cases.
- Business rules that belong in the client application.

Do not create a use case for every simple repository operation.

Introduce use cases when they improve separation, reuse, or testability.

Do not duplicate business rules that are controlled by the external API.

### 5.4 UI Layer

The UI layer contains:

- Screens and views.
- ViewModels.
- Feature-specific widgets.
- Shared UI components.

Views are responsible for presentation and user interaction.

ViewModels manage screen state and presentation logic.

Views should not communicate directly with the HTTP client or API services.

## 6. MVVM Standards

### 6.1 Views

Views should:

- Render application state.
- Display loading, success, empty, and error states.
- Capture user input.
- Trigger ViewModel operations.
- Navigate through the configured routing system.

Views should not contain API communication or substantial business logic.

### 6.2 ViewModels

ViewModels should:

- Manage screen-specific state.
- Expose state to the UI.
- Coordinate user actions.
- Call repositories or appropriate use cases.
- Handle presentation-level errors.
- Notify listeners when state changes.
- Manage asynchronous operations and prevent inappropriate state updates after disposal.

Use `ChangeNotifier` where appropriate and expose ViewModels through Provider.

Avoid placing unrelated feature state into one global ViewModel.

### 6.3 State Management

Use Provider as the approved state management solution.

Guidelines:

- Keep state close to the feature that owns it.
- Separate shared application state from screen-specific state.
- Avoid unnecessary global state.
- Avoid unnecessary provider nesting.
- Dispose resources and subscriptions appropriately.
- Prevent duplicate requests where practical.
- Avoid unnecessary notifications and widget rebuilds.

## 7. API Integration Standards

The Flutter application communicates with an external API service.

The application must follow the API contract and must not assume undocumented behaviour.

### 7.1 HTTP Communication

Use Dio through the centralized network infrastructure.

- Do not create independent Dio instances throughout the application.
- Centralize base URL configuration.
- Configure connection and receive timeouts.
- Centralize authentication headers.
- Handle HTTP status codes consistently.
- Use interceptors where appropriate.
- Keep request and response processing outside UI widgets.

### 7.2 API Contract

- Use only confirmed API endpoints.
- Use the documented HTTP methods.
- Follow the actual request parameter names.
- Follow the actual response structures.
- Do not invent API fields or endpoints.
- Do not assume that an endpoint supports pagination unless confirmed.
- Do not assume that API errors share a particular JSON structure.

If an API contract is unclear, identify the uncertainty before implementing dependent functionality.

### 7.3 Server-Controlled Information

The API is the authority for:

- Product prices.
- Discounts.
- Inventory and availability.
- Package prices.
- Cart totals.
- Delivery fees.
- Delivery zones.
- Delivery windows.
- Payment method availability.
- Order statuses.
- Payment statuses.
- Cancellation eligibility.

Do not independently calculate or override authoritative server values.

The application may perform local calculations for presentation or input assistance, but these must never replace server-confirmed values or be treated as final transaction amounts.

### 7.4 Authentication

- Store authentication tokens using FlutterSecureStorage.
- Never store authentication tokens in SharedPreferences.
- Attach authentication tokens through centralized HTTP configuration.
- Handle expired or invalid authentication appropriately.
- Clear authentication credentials during logout.
- Avoid exposing tokens in logs or error messages.

### 7.5 Error Handling

- Handle network failures.
- Handle HTTP errors.
- Handle unexpected response structures.
- Handle serialization failures.
- Handle authentication failures.
- Provide understandable messages to customers.
- Preserve useful diagnostic information for development without exposing sensitive data.

Do not assume every error response contains a `message` field or follows a standard JSON envelope.

### 7.6 Idempotency

Where the API requires an idempotency key, generate and submit one according to the API contract.

Do not generate a new key for every retry of the same logical operation.

Avoid duplicate order placement and other unintended repeated operations.

## 8. Data Models and Serialization

Use `json_serializable` for JSON model generation.

Guidelines:

- Model fields should reflect actual API responses.
- Use appropriate Dart types.
- Handle nullable fields intentionally.
- Keep serialization separate from presentation logic.
- Avoid placing widgets or UI dependencies in data models.
- Regenerate generated files after modifying annotated models.
- Do not manually modify generated files unless the generator workflow explicitly requires it.

Generated files should remain consistent with their source annotations.

## 9. Repository and Service Standards

### 9.1 Services

Services are responsible for communication with external systems.

Examples:

- Authentication API service.
- Product API service.
- Cart API service.
- Order API service.
- Payment API service.

Services should focus on request execution, response retrieval, and API-specific processing.

They should not contain UI logic or screen-specific state.

### 9.2 Repositories

Repositories provide a consistent interface for retrieving and coordinating application data.

They should:

- Encapsulate data access.
- Coordinate relevant services.
- Convert API responses into appropriate application models where needed.
- Handle data-source-specific concerns.
- Expose understandable operations to ViewModels and use cases.

Avoid duplicating API request logic across ViewModels.

## 10. Navigation Standards

Use GoRouter for application navigation.

- Define routes centrally.
- Use named routes where appropriate.
- Pass required route parameters explicitly.
- Avoid hardcoded navigation logic scattered across widgets.
- Protect authenticated routes appropriately.
- Handle authentication-related redirects consistently.
- Support deep links where required by the application.

Navigation decisions should remain consistent with the configured routing architecture.

## 11. Local Storage Standards

Use the appropriate storage solution for each type of information.

### SharedPreferences

Use for non-sensitive local preferences, such as:

- Theme preference, if configurable.
- Onboarding completion.
- Non-sensitive user interface preferences.

### FlutterSecureStorage

Use for sensitive information, especially authentication credentials and tokens.

Do not store sensitive authentication data in ordinary local preferences.

## 12. Dependency Management

- Prefer Flutter and Dart standard libraries where sufficient.
- Reuse approved project dependencies.
- Avoid adding packages for trivial functionality.
- Check package compatibility before installation.
- Avoid abandoned or unmaintained packages.
- Review package permissions and platform requirements.
- Keep `pubspec.yaml` dependencies organized.
- Remove unused dependencies when appropriate.

Do not introduce major architectural dependencies without approval.

## 13. Testing Standards

Testing should be included throughout development.

### 13.1 Unit Tests

Use unit tests for:

- ViewModel logic.
- Repository behaviour.
- Data transformation.
- Validation.
- Utility functions.
- Business rules implemented in the client.

### 13.2 Widget Tests

Use widget tests for:

- Screen rendering.
- User interactions.
- Loading states.
- Empty states.
- Error states.
- Form validation.
- Reusable components.

### 13.3 Integration Tests

Use integration tests for important end-to-end flows, such as:

- Customer authentication.
- Product browsing.
- Cart operations.
- Checkout.
- Payment navigation.
- Order tracking.

### 13.4 Testing Rules

- Tests should be repeatable.
- Avoid dependence on production data.
- Mock external API interactions where appropriate.
- Test success and failure scenarios.
- Test important edge cases.
- Do not mark a feature as verified without executing its relevant tests.

Use `flutter_test` as the standard Flutter testing framework.

## 14. Performance Standards

- Use `const` widgets where appropriate.
- Avoid unnecessary widget rebuilds.
- Use lazy list construction for long collections.
- Avoid loading unnecessarily large images.
- Dispose controllers and other resources correctly.
- Avoid unnecessary API requests.
- Avoid expensive synchronous work on the UI thread.
- Keep animations purposeful and lightweight.

Performance improvements should not introduce unnecessary complexity.

## 15. Security and Privacy

- Never hardcode secrets, passwords, API credentials, or private tokens.
- Do not expose authentication tokens in logs.
- Use secure storage for sensitive credentials.
- Validate user input before submission.
- Do not trust client-side validation as a replacement for API validation.
- Avoid collecting unnecessary personal information.
- Do not expose sensitive customer information in error messages.
- Follow platform security and permission requirements.

## 16. Logging and Debugging

- Use appropriate logging during development.
- Avoid excessive logging.
- Never log passwords, OTPs, authentication tokens, or other sensitive information.
- Remove temporary debugging output before release.
- Keep error diagnostics useful and understandable.
- Do not expose internal stack traces to customers.

## 17. Accessibility and Responsive Design

- Support different mobile screen sizes.
- Use appropriate touch target sizes.
- Maintain readable text.
- Provide accessible labels for icon-only controls.
- Maintain sufficient colour contrast.
- Do not communicate status through colour alone.
- Handle long text safely.
- Avoid horizontal overflow.
- Support text scaling where practical.

## 18. Code Quality and Static Analysis

Run static analysis regularly.

Use:

```bash
flutter analyze
```

Run tests using:

```bash
flutter test
```

Before considering a feature complete:

- Resolve relevant analysis errors.
- Review warnings.
- Execute relevant tests.
- Remove unused code and imports.
- Verify the feature on the target device or emulator.
- Check that unrelated features remain unaffected.

Follow the project's configured Dart analyzer rules.

Do not suppress analyzer warnings without understanding and documenting the reason.

## 19. Git and Change Management

- Keep changes focused on one feature or logical task.
- Use meaningful commit messages.
- Avoid committing generated secrets or local credentials.
- Do not overwrite existing work without authorization.
- Review changes before committing.
- Avoid unrelated formatting or refactoring during feature development.
- Keep generated files and dependency lockfiles consistent with project changes.

## 20. AI-Generated Code Standards

All AI-generated code must follow this document.

AI coding assistants must:

1. Read relevant project documentation before implementation.
2. Inspect existing code before creating or modifying files.
3. Follow the established folder structure.
4. Reuse existing patterns and components.
5. Avoid inventing API contracts.
6. Avoid unnecessary dependencies.
7. Explain significant architectural changes.
8. Run appropriate analysis and tests.
9. Report incomplete work and unresolved issues.
10. Avoid modifying unrelated files.

AI-generated code must be reviewed rather than accepted blindly.

## 21. Completion Criteria

A feature can be considered complete when:

- It meets the approved requirements.
- It follows the established architecture.
- It follows the approved design system.
- API integration follows the confirmed contract.
- Loading, success, empty, and error states are handled where relevant.
- Relevant tests have been executed successfully.
- Static analysis has been checked.
- No known critical issues remain.
- Progress is accurately reflected in `PROGRESS_TRACKER.md`.

If a required verification step cannot be performed, report the feature as incomplete or awaiting verification.

## 22. Final Rule

Consistency, readability, maintainability, and correctness take priority over unnecessary complexity.

When uncertain about an implementation decision, inspect the existing project, consult the relevant documentation, and clarify unresolved requirements before introducing assumptions.