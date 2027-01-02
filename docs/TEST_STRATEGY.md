# FreshFreeze Test Strategy and Infrastructure

Status: Established 2027-01-01 for Unit 004 / 004.001.

## 1. Test Layers

| Layer | Purpose | Location |
|---|---|---|
| Flutter unit tests | Pure logic, view models, DTOs, repositories with fakes | `test/*_view_model_test.dart`, `test/*_repository_test.dart` |
| Flutter widget tests | UI rendering, navigation, interaction states | `test/*_test.dart` (widgets/screens) |
| Flutter integration/API-contract tests | Request mapping and response mapping against a controlled fake HTTP adapter | `test/api_client_test.dart`, `test/*_integration_test.dart` |
| Backend contract/integration tests | Laravel route, validator, controller, middleware behaviour | Backend PHPUnit suite (not present in this workspace) |
| End-to-end | Customer journeys on a device/staging environment | Manual procedures below (no E2E harness present) |

## 2. Deterministic Fakes

- Shared `ApiClient` with `MockClient` (package:http/testing.dart) for isolated request/response mapping.
- `InMemorySecureTokenStore` for session tests.
- Fake repositories return deterministic payloads; production/mock data is never presented as backend authority.

## 3. Commands and Prerequisites

| Tool | Version recorded |
|---|---|
| Flutter | 3.50.4 stable |
| Dart SDK | 3.14.4 |
| PHP | 8.5.12 CLI |
| Composer | 2.8.12 |

Commands:

- `flutter test` — all Flutter widget/unit/integration tests.
- `flutter test <file>` — focused suite.
- `flutter analyze` — static analysis.
- `php artisan test` / PHPUnit — backend suite; **Not Run** (no Laravel application source present in this workspace).
- Manual device/staging checks — procedures below.

## 4. Requirement-to-Layer Mapping

- API client configuration, error mapping, token isolation: `test/api_client_test.dart`.
- Auth/session lifecycle and secure token storage: `test/auth_session_controller_test.dart`.
- Catalogue categories/products query mapping: `test/catalogue_repository_test.dart`.
- Product details/variation mapping and not-found: `test/product_details_repository_test.dart`.
- Package listing and package cart routes/bounds: `test/promotional_package_repository_test.dart`.
- Cart product/package routes, validation, totals: `test/cart_api_test.dart`.
- Address CRUD and delivery zones/quotes: `test/address_delivery_repository_test.dart`.
- Order creation contract/idempotency/refresh: `test/order_repository_test.dart`.
- Order history/cancel routes: `test/order_history_repository_test.dart`.
- Tracking timeline/rider/ETA/no GPS: `test/tracking_repository_test.dart`.
- Payment initiation/verify/reference and status: `test/payment_repository_test.dart`.
- Quotation create/history and length constraints: `test/quotation_integration_test.dart`.
- Notifications list/read UUID: `test/notification_integration_test.dart`.
- Unit 002 local state units: their respective `test/*_test.dart`.

## 5. Manual Device/Staging Procedures (repeatable)

1. **Backend contract check:** Start Laravel with `php artisan test` and a controlled environment; verify `/api/v1` auth, cart, order, payment and notification routes. *Not Run — backend not present.*
2. **Secure token storage:** On a device, complete OTP login, force-stop and reopen; confirm session persists and tokens are not visible in logs or storage dumps.
3. **Offline/error states:** Disable network, trigger a read and mutation; confirm loading/empty/error states and preserved input.
4. **Checkout/no zones:** Configure zero active zones; confirm checkout blocked with delivery-unavailable explanation and no fabricated fee/window.
5. **Payment:** With backend active gateway only, initiate and verify; confirm no provider selector, server-side verification, and no duplicate records on retry.
6. **Tracking:** Open a dispatched order; confirm timeline/ETA/rider only when returned and no GPS/map.

These are manual procedures; automated tests do not establish physical-device or backend runtime behaviour.

## 6. Evidence Rules

- Passed mocks prove mapping, not backend integration.
- Backend PHP/PHPUnit results are **Not Run** in this workspace.
- Any unexecuted command is recorded as Not Run, never Passed.
