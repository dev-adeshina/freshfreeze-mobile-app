# Fresh Freeze — Application Architecture

## 1. Architectural Overview

Fresh Freeze uses a layered, feature-oriented Flutter architecture based on the Model-View-ViewModel (MVVM) pattern.

The architecture is designed to provide:

- Clear separation of responsibilities.
- Maintainable and reusable code.
- Testable application logic.
- Consistent API integration.
- Scalable feature organisation.
- A straightforward development experience.

The application communicates with an external REST API for backend operations and business data.

The Flutter application is responsible for presentation, navigation, customer interactions, local application state, and API integration.

The API remains the authority for business data and operations, including product information, pricing, inventory, orders, payments, and delivery information.

## 2. Technology Stack

The approved technology choices are:

| Area | Technology |
|---|---|
| Framework | Flutter |
| Programming language | Dart |
| Architecture | Layered architecture |
| Project organisation | Feature-oriented |
| UI pattern | MVVM |
| State management | Provider |
| Navigation | GoRouter |
| HTTP client | Dio |
| JSON serialization | json_serializable |
| Local preferences | SharedPreferences |
| Secure storage | FlutterSecureStorage |
| Testing | flutter_test |
| Static analysis | Dart analyzer |

Additional packages may be introduced when a clear requirement justifies them.

Avoid adding dependencies that duplicate existing functionality or unnecessarily increase project complexity.

## 3. Project Structure

The intended application structure is:

```text
lib/
├── core/
│   ├── config/
│   ├── constants/
│   ├── exceptions/
│   ├── network/
│   ├── routing/
│   ├── theme/
│   └── utils/
│
├── data/
│   ├── models/
│   ├── repositories/
│   └── services/
│
├── domain/
│   ├── models/
│   └── use_cases/
│
├── ui/
│   ├── core/
│   │   └── widgets/
│   │
│   └── features/
│       ├── auth/
│       ├── home/
│       ├── catalogue/
│       ├── cart/
│       ├── packages/
│       ├── profile/
│       ├── addresses/
│       ├── checkout/
│       ├── payments/
│       ├── orders/
│       ├── tracking/
│       ├── notifications/
│       └── quotations/
│
└── main.dart
```

This represents the intended structure, not a requirement to create every directory immediately.

Directories should be introduced as their corresponding features are implemented.

Keep related functionality together and avoid creating unnecessary folders for features that contain only a small amount of code.

## 4. Architectural Layers

### 4.1 Core Layer

The `core/` directory contains application-wide functionality shared across multiple features.

Responsibilities include:

- Application configuration.
- Shared constants.
- Network configuration.
- API client setup.
- Common exceptions and error handling.
- Navigation configuration.
- Theme definitions.
- Dependency registration and setup.
- General utility functions.

Feature-specific functionality should not be placed in `core/` merely because it is reusable in one or two screens.

### 4.2 Data Layer

The `data/` directory manages communication with external data sources and coordinates data retrieval.

It contains models, services, and repositories.

#### Models

Models represent data structures exchanged with the API or used within the application.

Responsibilities include:

- Representing API request data.
- Representing API response data.
- Handling JSON serialization and deserialization.
- Providing predictable data types.
- Handling nullable and optional API fields appropriately.

Use `json_serializable` for JSON serialization where appropriate.

API response models should accurately reflect the documented API contract.

Domain models should be introduced when application logic benefits from having data structures independent of API response formats.

#### Services

Services handle communication with external systems.

Examples include:

- Authentication API service.
- Product API service.
- Cart API service.
- Order API service.
- Payment API service.
- Notification API service.
- Quotation API service.

Services are responsible for executing API requests and handling the corresponding responses.

Services should not contain screen-specific presentation logic.

#### Repositories

Repositories provide a consistent interface for accessing application data.

Responsibilities include:

- Coordinating data access.
- Using appropriate services.
- Transforming API responses into application data where necessary.
- Providing data to ViewModels and use cases.
- Handling appropriate data-source decisions.
- Keeping API communication details out of the UI.

Repositories should not duplicate business operations already provided by the API.

### 4.3 Domain Layer

The `domain/` directory contains application-specific concepts and operations that benefit from separation from external data access.

#### Models

Domain models represent application concepts independently of external API response structures where necessary.

They should be introduced when they provide meaningful separation or simplify application logic.

#### Use Cases

Use cases represent meaningful application operations.

Examples include:

- Request customer OTP.
- Verify customer OTP.
- Validate cart.
- Place an order.
- Initiate payment.
- Cancel an order.

Use cases should be introduced when they provide meaningful separation or encapsulate complex application logic.

Do not create unnecessary use cases for every simple API request.

The domain layer should not depend directly on Flutter widgets, UI components, or HTTP implementation details.

### 4.4 UI Layer

The `ui/` directory contains the customer-facing interface and presentation logic.

It includes:

- Screens and Views.
- ViewModels.
- Feature-specific widgets.
- Shared UI components.

The UI layer should not communicate directly with the HTTP client or execute API requests inside widgets.

Views interact with ViewModels, which coordinate application operations through repositories or use cases.

## 5. MVVM Pattern

The application uses the Model-View-ViewModel pattern.

### Views

Views are responsible for:

- Displaying information.
- Collecting customer input.
- Handling user interactions.
- Rendering loading, success, empty, and error states.
- Observing ViewModel state.

Views should remain focused on presentation and should not contain API communication or complex business logic.

### ViewModels

ViewModels are responsible for:

- Managing screen state.
- Handling presentation logic.
- Responding to user actions.
- Calling repositories or use cases.
- Exposing data and state to Views.
- Managing loading, success, and error states.
- Notifying the UI when relevant state changes.

Provider will be used to expose ViewModels and their state to the widget tree.

### Models

Models represent application data and should not contain screen-specific presentation responsibilities.

## 6. State Management

Provider is the approved state management solution.

Use Provider to:

- Expose ViewModels to the widget tree.
- Observe state changes.
- Share appropriate application-level state.
- Manage feature-specific state.
- Provide dependencies to relevant parts of the application.

Use `ChangeNotifier` where appropriate for ViewModels.

State should be scoped appropriately:

- Screen-level state belongs to the relevant screen or feature.
- Feature-level state should be shared only where necessary.
- Application-wide state should be reserved for genuinely global concerns.

Avoid placing all application state in a single global provider.

Do not use Provider as a replacement for repositories or application data services.

## 7. Navigation

GoRouter is the approved navigation solution.

It will manage:

- Application routes.
- Navigation between features.
- Nested navigation where necessary.
- Route parameters.
- Deep links where required.
- Authentication-related navigation.
- Protected customer routes.

Authentication state should determine access to protected customer screens.

Navigation decisions should be centralised rather than scattered throughout the application.

## 8. API Communication

Dio is the approved HTTP client.

A centralised API configuration should manage:

- Base URL.
- Connection and receive timeouts.
- Request headers.
- Authentication headers.
- Interceptors.
- Response handling.
- Network exceptions.
- Request and response configuration.

Feature-specific API services should use the shared Dio configuration.

### API Integration Rules

- Follow the documented API endpoints and contracts.
- Use the appropriate HTTP methods.
- Send only supported request fields.
- Parse responses using appropriate models.
- Handle nullable and optional response fields.
- Handle unsuccessful HTTP responses.
- Avoid duplicating API operations in multiple services.
- Do not place API requests directly inside UI widgets.
- Do not assume undocumented API behaviour.

### API Error Handling

The API does not yet have a confirmed standard error response format.

The application should distinguish HTTP status codes, network failures, and application-level errors without assuming an unconfirmed JSON error structure.

A consistent application-level error-handling approach should be established when the API error contract is clarified.

## 9. Authentication and Secure Storage

FlutterSecureStorage is the approved solution for sensitive local storage.

Authentication responsibilities include:

- Requesting customer OTPs.
- Verifying OTPs.
- Receiving authentication tokens.
- Securely storing authentication tokens.
- Attaching tokens to authenticated API requests.
- Handling expired or invalid authentication.
- Logging out and clearing authentication information.

SharedPreferences must not be used to store authentication tokens or other sensitive credentials.

Authentication state should be coordinated with navigation so that customers are directed to the appropriate screens.

The application must not log authentication tokens, OTPs, or other sensitive authentication information.

## 10. Local Preferences

SharedPreferences is intended for non-sensitive local preferences.

Possible uses include:

- Theme preferences.
- Onboarding completion state.
- Non-sensitive UI preferences.
- Other lightweight application settings.

It should not replace the external API as the source of truth for customer accounts, products, orders, payments, or inventory.

Sensitive information must be stored using an appropriate secure storage solution.

## 11. Feature Organisation

Each feature should keep its presentation responsibilities together.

For example:

```text
ui/
└── features/
    └── catalogue/
        ├── views/
        ├── view_models/
        └── widgets/
```

Feature-specific models, services, and repositories should be organised within the data layer as the project grows.

Shared functionality should remain in the appropriate shared layer.

The feature structure should remain consistent across the application without forcing unnecessary folders or abstractions.

## 12. Dependency Management

Application dependencies should be configured centrally where practical.

Responsibilities include:

- Creating shared API client instances.
- Configuring repositories and services.
- Providing ViewModels to the UI.
- Managing dependencies required by application features.

Provider may be used for dependency provision alongside state management.

Dependencies should be created and configured in predictable locations rather than repeatedly instantiated inside widgets.

Avoid introducing a separate dependency injection framework unless the project develops a clear need for one.

## 13. Notifications

The application will support:

- In-app notifications retrieved from the API.
- Push notifications for relevant customer updates.

The notification architecture should separate:

- Notification permission handling.
- Push notification registration.
- Device token management.
- Notification delivery integration.
- In-app notification retrieval.
- Notification read status.
- Notification display and navigation.

The push notification provider and the API contract for device-token registration are not yet confirmed.

These must be established before implementing push notification integration.

Push notifications should complement in-app notifications rather than replace them.

## 14. Testing Strategy

The project should use three primary testing levels.

### Unit Tests

Test isolated application logic, including:

- ViewModels.
- Repositories.
- Use cases.
- Data transformations.
- Validation logic.
- Utility functions.

### Widget Tests

Test UI components and screen behaviour, including:

- Widget rendering.
- User interactions.
- Loading states.
- Empty states.
- Error states.
- State changes.

### Integration Tests

Test important customer journeys, including:

- Authentication.
- Product browsing.
- Cart operations.
- Checkout.
- Payment flows.
- Order tracking.
- Notifications where applicable.

Tests should use appropriate mocks or controlled test environments rather than depending unnecessarily on a live backend.

## 15. Code Quality

All code should follow Dart and Flutter conventions.

Development should include:

- Consistent formatting.
- Meaningful naming.
- Null safety.
- Appropriate separation of responsibilities.
- Reusable widgets where justified.
- Appropriate exception handling.
- Static analysis.
- Relevant automated tests.

Run the Dart formatter and static analyzer after meaningful code changes.

Resolve issues introduced by implementation before considering a task complete.

## 16. Architecture Guidelines

The following principles should guide development:

1. Keep presentation logic separate from data access.
2. Keep API communication out of Views.
3. Use ViewModels to manage presentation state.
4. Use repositories to coordinate data access.
5. Introduce use cases when they provide meaningful value.
6. Prefer composition and reusable components.
7. Avoid unnecessary abstraction.
8. Avoid unnecessary dependencies.
9. Keep feature responsibilities clearly separated.
10. Respect the external API as the authority for backend business data.
11. Make important application logic testable.
12. Centralise shared application configuration.
13. Do not introduce architectural changes without explaining their purpose.

## 17. Open Architectural Decisions

The following areas require further definition when their implementation becomes relevant:

- Push notification provider and device-token registration contract.
- API error response standard.
- Environment-specific API configuration.
- Deep-link requirements.
- Offline behaviour and local caching strategy.

These decisions should be documented when confirmed.

---

**Document Status:** Initial architecture specification.

**Architecture:** Layered, feature-oriented MVVM.

**State Management:** Provider.

**Navigation:** GoRouter.

**Networking:** Dio.

**Backend Integration:** External REST API.