# API Contract Traceability

Maps implemented endpoints to repositories and contract tests.

| Endpoint | Repository | Test |
|---|---|---|
| GET /categories | CatalogueRepository.categories | catalogue_repository_test.dart |
| GET /products (q, category, per_page, page) | CatalogueRepository.products | catalogue_repository_test.dart |
| GET /products/{product} | ProductDetailsRepository.fetchProduct | product_details_repository_test.dart |
| GET /inventory/availability | ProductApi.checkAvailability | (api_client scope) |
| GET /packages | PackageRepository.packages | promotional_package_repository_test.dart |
| POST /customer/cart/items | CartRepository.addProduct | cart_api_test.dart |
| PUT/DELETE /customer/cart/items/{id} | CartRepository.updateProduct/deleteProduct | cart_api_test.dart |
| POST /customer/cart/packages | CartApi.addPackage | cart_api_test.dart, promotional_package_repository_test.dart |
| PUT/DELETE /customer/cart/packages/{id} | CartApi.updatePackage/deletePackage | cart_api_test.dart |
| POST /customer/cart/validate | CartRepository.validateCart | cart_api_test.dart |
| GET/POST/PUT/DELETE /customer/addresses | AddressRepository | address_delivery_repository_test.dart |
| GET /delivery-zones | DeliveryRepository.zones | address_delivery_repository_test.dart |
| POST /delivery-fee | DeliveryRepository.quote | address_delivery_repository_test.dart |
| POST /customer/orders | OrderRepository.createOrder | order_repository_test.dart |
| GET /customer/orders, GET /customer/orders/{id} | OrderHistoryRepository | order_history_repository_test.dart |
| POST /customer/orders/{id}/cancel | OrderHistoryRepository.cancelOrder | order_history_repository_test.dart |
| GET /customer/orders/{id}/tracking | TrackingRepository | tracking_repository_test.dart |
| POST /customer/orders/{id}/payments/* | PaymentApi | payment_repository_test.dart |
| GET/POST /customer/payments/{id}/* | PaymentRepository | payment_repository_test.dart |
| GET /customer/notifications, POST read | NotificationRepository | notification_integration_test.dart |
| GET/POST /customer/quotation-requests | QuotationRepository | quotation_integration_test.dart |
| /auth/customer/* | AuthSessionController | auth_session_controller_test.dart |

Unsupported endpoints (not called): `/home`, package detail, push token, global recommendations, live GPS.
