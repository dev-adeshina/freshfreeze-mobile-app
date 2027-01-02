# End-to-End Customer Journey (Manual/Staging)

Status: Not Run against a live backend in this workspace.

## Prerequisites
- Flutter build (debug APK), physical device or emulator.
- Laravel backend on staging with test database, Sanctum, active delivery zones, and payment gateway in test/sandbox mode.
- Configured `API_BASE_URL` pointing to staging `/api/v1`.

## Journey Steps
1. OTP request -> verify -> session restore (`/auth/customer/otp/request`, `/auth/customer/otp/verify`, `/auth/customer/me`).
2. Browse categories/products (`/categories`, `/products`).
3. Product details and variation quantity selection.
4. Package selection and add package to cart.
5. Add product variation to cart; update/remove.
6. Address CRUD and active-zone fee quote (`/delivery-zones`, `/delivery-fee`).
7. Cart validation (`/customer/cart/validate`) and checkout eligibility.
8. Create order with idempotency key (`/customer/orders`); refresh cart.
9. Initiate payment (backend-controlled), verify server-side, bank reference max 120.
10. Order history/details, tracking timeline, optional rider/ETA; cancel only when can_cancel true.
11. In-app notifications list/read by UUID; quotation subject/request details.

## Failure-path checks (no false success)
- No active zone blocks checkout.
- Stale stock / invalid variation surfaces 422 and preserves last valid state.
- Expired session (401) clears token and blocks protected routes.
- OTP throttle (429) handled with clear message.
- Payment failure remains pending/failed until server verification.

## No-go UI checks
- No payment provider selector.
- No push-token/permission flow.
- No live GPS/map.
- No fabricated ETA/events.

## Evidence to record
- Device model/OS, Flutter build, backend environment, API base URL, result per step, screenshots, timestamps.
