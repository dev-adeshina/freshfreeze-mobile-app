# Fresh Freeze — Project Overview

## 1. Project Introduction

Fresh Freeze is a Flutter mobile application for customers of the Fresh Freeze frozen-food platform.

The application provides customers with a convenient way to discover frozen-food products, explore promotional packages, manage shopping carts, place orders, make payments, and monitor order progress.

The mobile application communicates with an external backend through its REST API. Product information, pricing, inventory availability, order processing, payment operations, and other business data are provided by that API.

## 2. Project Goals

The primary goals of the application are to:

- Provide customers with a convenient mobile shopping experience.
- Make product discovery and purchasing straightforward.
- Allow customers to manage their profiles and delivery addresses.
- Simplify cart management and checkout.
- Support the available payment methods.
- Allow customers to view their orders and track order progress.
- Provide access to promotional packages and complementary product recommendations.
- Support customer quotation requests.
- Keep customers informed through in-app and push notifications.
- Improve customer access to Fresh Freeze services through a dedicated mobile application.

## 3. Target Users

The primary users are Fresh Freeze customers who want to purchase frozen-food products through a mobile device.

The application is designed for customers who want to:

- Browse available products.
- Check product variations, prices, and availability.
- Purchase individual products or promotional packages.
- Manage delivery information.
- Complete payments.
- View order history and current order status.
- Submit and monitor quotation requests.
- Receive relevant account, order, payment, and delivery notifications.

The mobile application is customer-facing. Administrative and staff operations are outside its scope.

## 4. Core Application Features

### 4.1 Customer Authentication

Customers should be able to:

- Request a one-time password (OTP) using their phone number.
- Verify their phone number using the OTP.
- Access their customer account.
- Retrieve their authenticated account information.
- Log out securely.

Authentication uses the customer authentication endpoints provided by the API.

### 4.2 Product Catalogue

Customers should be able to:

- Browse product categories.
- View published products.
- Search for products.
- Filter products by category.
- View product details.
- View product images and descriptions.
- Explore available product variations.
- View variation units, quantity limits, and pricing.
- View product availability information.

Product information, prices, and availability must come from the API.

### 4.3 Product Recommendations

The application should support complementary product recommendations.

Customers may discover related products, such as groceries, ingredients, and other products that complement their selected products.

Requirements:

- Display recommendations associated with a product.
- Display recommendations in the shopping cart where available.
- Allow customers to select recommended products explicitly.
- Allow customers to choose quantities.
- Add selected products through the normal cart process.

Recommendations are suggestions only. The application must never add recommended products automatically.

Recommended products remain ordinary catalogue products and follow the existing pricing, availability, cart, and checkout rules.

### 4.4 Promotional Packages

Customers should be able to:

- Browse available promotional packages.
- View package descriptions and included products.
- View package pricing and discounts.
- View package availability.
- See availability issues where applicable.
- Add available packages to their cart.
- Choose package quantities where supported.

Package prices, discounts, and availability are determined by the API.

The application must not independently calculate authoritative package prices or discounts.

A package may be publicly visible but unavailable for purchase. Such packages should remain distinguishable from available packages, with purchasing disabled when the API reports issues.

### 4.5 Shopping Cart

Customers should be able to:

- View cart items.
- View promotional packages in their cart.
- Add products.
- Update product quantities.
- Remove products.
- Add promotional packages.
- Update package quantities.
- Remove promotional packages.
- View prices, discounts, and totals.
- View availability and validation issues.
- Review cart recommendations.
- Validate their cart before checkout.

The cart must distinguish ordinary product items from promotional package items.

The API is the authority for cart prices, discounts, totals, stock availability, and checkout eligibility.

### 4.6 Customer Profile

Customers should be able to:

- View their profile information.
- Update their name.
- Update their email address.
- View their registered phone number.
- View phone verification information.

Phone number changes are not part of the currently documented profile update operation.

### 4.7 Delivery Address Management

Customers should be able to:

- View saved delivery addresses.
- Add a delivery address.
- View address details.
- Update an address.
- Delete an address.
- Set a default delivery address.

Address information includes:

- Address label.
- Street.
- City.
- State.
- Delivery zone.
- Landmark.
- Additional delivery notes.
- Default address selection.

Delivery zones must be retrieved from the API rather than hardcoded into the application.

### 4.8 Checkout and Order Placement

Customers should be able to:

- Review their cart before checkout.
- Select a saved delivery address.
- Manage delivery addresses when necessary.
- Select an available delivery zone.
- Select a delivery window offered for that zone.
- Review delivery fees and order totals.
- Provide customer details where required.
- Submit an order.
- Receive confirmation of successful order creation.

Order placement must respect API validation and idempotency requirements.

The application must use server-provided order totals rather than treating locally calculated amounts as authoritative.

### 4.9 Payments

The application should support payment methods made available by the backend.

The currently identified payment options are:

- Bank transfer.
- Paystack.
- Flutterwave.

Payment provider availability and configuration are controlled by the backend.

Depending on the selected payment method, customers should be able to:

- Initiate payment.
- View payment information.
- Follow an external payment authorization flow when required.
- Submit a bank-transfer payment reference.
- Check payment status.
- View payment instructions and relevant transaction information.

Bank-transfer verification is handled outside the customer's direct payment-verification operation.

The application must display payment status based on API responses.

### 4.10 Order History and Order Details

Customers should be able to:

- View their previous orders.
- View individual order details.
- View order numbers and statuses.
- View ordered products and promotional packages.
- View delivery information.
- View order totals and discounts.
- View payment information.
- View order status history.
- Cancel orders when the API indicates cancellation is permitted.

The application must respect the API's order cancellation eligibility.

### 4.11 Order Tracking

The application should provide status-based order tracking.

Customers should be able to:

- View the current order status.
- View the order status timeline.
- View delivery status when available.
- View estimated delivery time when provided.
- View rider information when available.
- Contact the rider through available contact information or WhatsApp links.

Tracking is based on order and delivery status information supplied by the API.

Live GPS tracking and map-based rider tracking are not part of the currently established requirements.

### 4.12 Notifications

Fresh Freeze will support both in-app notifications and push notifications.

#### In-App Notifications

Customers should be able to:

- View notifications retrieved from the API.
- Identify read and unread notifications.
- Open notification information.
- Mark notifications as read.
- Review relevant updates about their account, orders, payments, deliveries, and other supported activities.

Notification content and read status are provided by the API.

#### Push Notifications

The application should support push notifications for relevant customer updates, including:

- Order status changes.
- Payment status updates.
- Delivery-related updates.
- Other relevant customer notifications supported by the service.

Push notifications should complement in-app notifications rather than replace them.

#### Push Notification Implementation Dependencies

The following details require confirmation before implementation:

- Push notification provider.
- Device registration-token API endpoint.
- Device-token registration and update requirements.
- Device-token removal requirements during logout or account changes.
- Notification payload structure.
- Deep-link or navigation behaviour when a notification is opened.

Do not assume a specific push notification provider or API contract until confirmed.

### 4.13 Quotation Requests

Quotation requests are a core customer-facing feature of Fresh Freeze.

Customers should be able to:

- Submit a quotation request.
- Provide a subject and detailed description of their requirements.
- View previously submitted quotation requests.
- View the current status of each request.
- Review feedback or notes when available.

The application should provide clear submission confirmation and validation feedback.

Quotation review and administrative processing are outside the scope of the customer mobile application.

## 5. Application Scope

### 5.1 Included in the Mobile Application

The customer-facing application includes:

- Customer authentication.
- Product catalogue.
- Product search and category browsing.
- Product details and variations.
- Product recommendations.
- Promotional packages.
- Shopping cart.
- Customer profile.
- Delivery address management.
- Delivery zone and delivery window selection.
- Checkout and order placement.
- Payment initiation and payment information.
- Order history and details.
- Order cancellation where permitted.
- Status-based order tracking.
- In-app notifications.
- Push notifications.
- Quotation requests.

### 5.2 Outside the Mobile Application Scope

The following operations are not part of this Flutter customer application:

- Administrative dashboards.
- Staff authentication and management.
- Product and category administration.
- Product recommendation administration.
- Inventory management and adjustments.
- Promotional package administration.
- Delivery zone administration.
- Rider and delivery assignment management.
- Manual payment verification by staff.
- Payment gateway configuration.
- Staff roles and permissions.
- Administrative quotation review.
- WhatsApp bot management.
- Backend operations and business-process implementation.

These capabilities belong to other parts of the Fresh Freeze platform.

## 6. Important Business Rules

The following rules must be respected throughout the mobile application:

1. **API authority:** The API is the source of truth for business data and operations.
2. **Pricing:** Product, package, discount, delivery, and order amounts must respect API-provided values.
3. **Inventory:** Product availability must reflect the latest information returned by the API.
4. **Pre-orders:** Products eligible for pre-order may be purchasable even when normal stock availability is insufficient.
5. **Recommendations:** Recommended products must only enter the cart through an explicit customer action.
6. **Packages:** Promotional package availability and pricing must be determined by the API.
7. **Delivery:** Delivery zones and delivery windows must be retrieved from the API.
8. **Authentication:** Authenticated customer operations must use the customer's authentication credentials.
9. **Orders:** Order placement must respect server validation and idempotency requirements.
10. **Payments:** Payment status must reflect the API's transaction information.
11. **Cancellation:** Customers may cancel only orders that the API identifies as cancellable.
12. **Tracking:** Order tracking must reflect actual status information; the application must not imply live GPS tracking where none exists.
13. **Notifications:** In-app and push notifications must reflect supported customer updates. Push notification infrastructure and API integration must be confirmed before implementation.

## 7. Development Priorities

Development should follow a structured progression:

1. Project foundation and application architecture.
2. Design system and reusable UI components.
3. API communication and application configuration.
4. Customer authentication.
5. Product catalogue and product details.
6. Shopping cart and promotional packages.
7. Customer profile and delivery addresses.
8. Checkout and order placement.
9. Payment integration.
10. Order history, details, and tracking.
11. Notifications and quotation requests.
12. Testing, refinement, and release preparation.

The implementation sequence may be adjusted when dependencies or testing requirements make another order more appropriate.

## 8. Project Success Criteria

The project will be considered successful when:

- Customers can authenticate and access their accounts.
- Customers can browse and discover products.
- Customers can manage their shopping carts.
- Customers can purchase available promotional packages.
- Customers can manage their delivery information.
- Customers can complete the order-placement process.
- Customers can use the payment methods supported by the backend.
- Customers can view their orders and payment information.
- Customers can track order progress through status updates.
- Customers can access in-app and push notifications.
- Customers can submit and monitor quotation requests.
- The application provides a consistent, reliable, and user-friendly experience.

## 9. Project Constraints and Open Items

Some implementation details remain subject to confirmation:

- The standard API error response format has not been established.
- Payment provider availability and the exact provider-selection contract require verification.
- The API's precise response behaviour for some unsuccessful operations requires further confirmation.
- The push notification provider and device-token registration API have not been confirmed.
- Notification payload structure and notification navigation behaviour require confirmation.
- Additional UI requirements may be refined during design and implementation.

These uncertainties must be documented and resolved when relevant rather than addressed through unsupported assumptions.

---

**Document Status:** Initial project overview  
**Application:** Fresh Freeze Flutter Mobile Application  
**Primary Platforms:** Android and iOS  
**Backend Integration:** External REST API