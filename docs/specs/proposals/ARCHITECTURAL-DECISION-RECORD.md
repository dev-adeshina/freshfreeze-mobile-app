# Architectural Decision Record — Catalogue to Product Details Navigation

**Status: ARCHITECTURE APPROVED — READY FOR SPECIFICATION RECONCILIATION**

This document prepares architectural recommendations for the approved Catalogue-to-Product-Details navigation amendment package. It is not an implementation plan, does not authorise implementation, and does not modify any canonical specification, source code, test, tracker, or completion record.

| Field | Details |
|---|---|
| Document ID | ADR-NAV-001 |
| Baseline | `docs/specs/proposals/PREREQUISITE-RESOLUTION-PLAN.md` |
| Affected proposals | PROP-002.001-NAV-001, PROP-002.004-CAT-001, PROP-002.003-CTX-001, PROP-001.007-ID-001, PROP-001.006-BOUND-001 |
| Date | 2026-12-30 |
| Status | ARCHITECTURE APPROVED — READY FOR SPECIFICATION RECONCILIATION |
| Architecture approval date | 2026-12-30 |
| Prepared by | AI assistant, documentation-only |

---

## 1. Purpose and Scope

This record establishes how the affected components should work together, who owns each responsibility, and what interfaces and data contracts are required. It uses the completed prerequisite investigation as its baseline and does not reopen previously approved amendment decisions unless a genuine technical conflict is demonstrated.

Scope is limited to the approved amendment package. Related-product navigation remains out of scope and blocked pending a separate decision.

---

## 2. Existing Architecture and Relevant Findings

### Existing architecture

- Flutter application using MVVM, Provider, and GoRouter.
- Feature-oriented UI under `lib/ui/features`.
- Application shell uses `IndexedStack` for Home, Shop/Catalogue, Cart, Orders, and Account.
- Catalogue is a tab inside the shell, not a GoRoute.
- Order and package detail screens use a `String` id, resolve from local mock data, and return `RouteNotFoundScreen` when unresolved.
- Product data is currently embedded in UI files as separate mock classes.
- There is no shared product repository, service, or provider.

### Verified implementation findings

- `CatalogueProductMock` has `name`, `detail`, `price`, and `available`, but no `id`.
- `HomeScreen._ProductMock` has `name`, `detail`, and `price`, but no `available` or `id`.
- Home and Catalogue use separate, duplicated product records.
- `ProductDetailsScreen` takes only `{super.key}` and hardcodes `"Boneless Beef"` and related products.
- `_ProductCard` is private and has no interaction callback.
- The catalogue uses a single `ListView` without a `ScrollController` or `PageStorageKey`.
- `AppRouter` has no `/product` route.
- `ProductDetailsViewModel` owns only weight and quantity state.

---

## 3. Architectural Problems Identified

1. **No stable product identity:** catalogue and home product models cannot support route parameters or identity resolution.
2. **No shared product data source:** Home, Catalogue, and Product Details use separate product records, so Product Details cannot resolve a selected catalogue product.
3. **Presentation/selection coupling is undefined:** `_ProductCard` has no approved interaction mechanism, and navigation must not be placed inside the card.
4. **Scroll preservation is unspecified:** the catalogue uses a simple `ListView`; preservation depends on the route/stack behaviour.
5. **Product Details field gaps:** several visible fields have no corresponding product data and must not be fabricated.
6. **Related-product navigation boundary:** related-product cards are presentation-only and must remain blocked.

---

## 4. Recommended Architecture

The recommended architecture is a local, mock-data-backed, ID-driven flow:

1. A shared product model and data source provide stable `String` product IDs and available product fields.
2. `002.004` owns catalogue-product selection and passes the selected product ID.
3. `002.001` owns route registration, route parameters, the navigation stack, and back navigation.
4. Product Details is pushed above the shell as `/product/:productId`.
5. `001.007` receives the `productId`, resolves the product from the shared data source, and displays it.
6. Catalogue browsing state remains temporary and in-memory.
7. Product Details weight and quantity remain local UI state, separate from product identity.
8. Related-product navigation remains blocked.

No API, backend, database, or remote service is introduced.

---

## 5. Product Identity and Data Model Recommendation

### Recommended model

Introduce a shared product model in the data layer, for example `lib/data/models/product.dart`, with fields limited to data that actually exists:

- `id`: stable `String`
- `name`: `String`
- `detail`: `String`
- `price`: `String`
- `available`: `bool`

Optional fields may be added only when genuine data exists. They should be nullable or clearly marked as unavailable. Do not populate them with fabricated values.

### ID assignment

- IDs must be stable opaque `String` values assigned in the shared data source.
- IDs must not be derived from display text, names, prices, or categories.
- Home, Catalogue, and Product Details should use the same product identity.
- The same shared record should be referenced by Home, Catalogue, and Product Details to avoid duplicated product records.

### Unknown or invalid ID handling

- The route extracts and validates `productId`.
- `ProductDetailsScreen` resolves the product from the shared data source.
- If no product is found, return `RouteNotFoundScreen`.
- Do not fall back to hardcoded `"Boneless Beef"` or any sample content.
- Related-product navigation is not included in this handling.

### Decision required

Project Owner approval is required for the exact ID values and ownership of the product identity.

---

## 6. Data-Source Ownership Recommendation

### Recommended location

Use the existing data-layer structure:

- `lib/data/models/product.dart` (or equivalent shared model)
- `lib/data/sources/local_product_data_source.dart` or `lib/data/repositories/product_repository.dart`

This follows the documented architecture without introducing a backend, API, database, or remote service.

### Ownership

**Approved decision:** the shared Product model and local data source belong in the existing application data layer. Ownership is not assigned to Unit 001.006, which remains presentation-only.

- Unit 001.006 uses product data for catalogue presentation but does not own shared product data.
- Unit 002.003 uses product data for browsing state.
- Unit 003 covers future API integration when separately authorised.
- The Project Owner has assigned shared product data ownership to the existing application data layer, not to Unit 001.006.

### Consumption

- Home consumes the shared product records for home presentation.
- Catalogue consumes the shared product records for browsing presentation.
- Product Details consumes the same records by `productId`.
- No screen should maintain a separate product mock list once the shared source is adopted.

### Missing or unavailable fields

Represent unavailable fields as nullable or omitted. Do not fabricate values. Static UI content must be clearly identified as presentation content, not product data.

---

## 7. Product Selection and Navigation Flow

### Recommended flow

1. A catalogue card reports that a product has been selected through a presentation callback.
2. `002.004` receives the selected product and obtains its stable ID.
3. `002.004` passes the ID to the navigation action owned by `002.001`.
4. `002.001` pushes `/product/:productId` above the shell.
5. `001.007` resolves the product from the shared data source and displays it.
6. Back navigation pops the Product Details route.
7. For catalogue-origin navigation, the catalogue tab and its state are restored.

### Interfaces and contracts

- **Card presentation contract:** the catalogue card may expose an optional selection callback, but it must not perform navigation or know the destination.
- **Selection contract:** `002.004` receives the selected product/ID and passes it to the navigation layer.
- **Route contract:** `002.001` defines `/product/:productId`, validates `productId`, and constructs `ProductDetailsScreen(productId: productId)`.
- **Resolution contract:** `001.007` resolves the product from the shared data source; missing product returns `RouteNotFoundScreen`.
- **State contract:** `002.003` preserves catalogue context; `002.001` owns route/stack behaviour.

### Catalogue card interaction

The recommended smallest suitable mechanism is an optional interaction callback supplied to the catalogue card. The card reports selection only; it does not navigate. Because `_ProductCard` is private to `001.006`, introducing the callback requires either a narrowly approved presentation change or a shared component. This is a Project Owner decision.

Navigation remains exclusively under `002.001`.

---

## 8. Catalogue State and Scroll Preservation Recommendation

### Recommended approach

Push Product Details above the shell. Because the shell remains mounted in the navigation stack, the catalogue tab and its `IndexedStack` child remain mounted, allowing the `ListView` to retain its scroll position through temporary widget state.

This is the simplest reliable approach and avoids global state, persistence, or additional browsing features.

### Explicit mechanism

If verification shows that scroll position is not retained, `001.006` may add a `PageStorageKey` to the catalogue `ListView` or an approved scroll controller. This is a presentation implementation detail and must remain within `001.006`.

### Ownership

- `002.001`: route stack and push/pop behaviour.
- `002.003`: catalogue browsing state and preservation requirement.
- `001.006`: catalogue scroll presentation and implementation.

### Verification

After implementation, verify scroll position and browsing context at supported screen sizes using widget/navigation tests and manual device verification.

---

## 9. Product Details Field-Mapping Recommendation

> **Amendment — Option C (Product Variations and Pack Sizes):** The earlier position below that "no product-specific options exist; keep weight controls as UI state, not product data" is superseded for the data structure only. Product variations and pack sizes are now supported as product data in the shared data layer. This approves the structure and its local interaction contract; it does **not** approve any actual FreshFreeze variation, pack size, default selection, or option-specific pricing. Actual product configurations and pricing rules require separate Project Owner approval.

### Fields from shared product data

- Product name: use shared product `name`.
- Product price: use shared product `price`.
- Product detail/attributes: use shared product `detail` where available.
- Availability: use shared product `available` to drive an approved availability presentation.
- Variations and pack sizes (Option C): `Product.variations` may contain `ProductVariation` records with a stable ID, display name, availability state, and associated `PackSize` records (stable ID/value, display label, availability state). Pack sizes belong to individual variations. Products may have multiple variations with distinct pack-size sets, a single variation, or no configured variations/pack sizes. Existing product prices remain unchanged; option selection does not calculate or alter prices until approved pricing rules exist.

### Fields not available from existing product data

- Product image: no image field exists; use an approved placeholder or asset strategy. Do not invent image URLs.
- Description: no description field exists; retain clearly identified static content or omit it.
- Category: no category field exists on the product model; retain a static presentation label or omit it.
- Actual variation/pack-size configurations: no real product offerings are approved. Keep the structure empty in `ProductRepository` until genuine configurations are approved; do not invent or derive options from names, descriptions, or sample values.
- Assurance row: static presentation content, not product data.
- Availability/delivery text: static presentation content, not product data.
- Related products: no shared data or IDs exist; remain presentation-only and blocked for navigation.
- Rating: no data exists; retain clearly identified static content or omit it.

### Data receipt and resolution

`ProductDetailsScreen` should accept `required String productId` and resolve the product from the shared data source. `ProductDetailsViewModel` should remain responsible for selected variation, selected pack size, and quantity state only. Product resolution should not be placed in the ViewModel unless a separate approved data-access contract is introduced.

When variations are configured, the screen displays available variations and, for the selected variation, only its available pack sizes. Products without configured variations or without available pack sizes show no empty or misleading option selectors, and no arbitrary default variation or pack size is assigned.

### Missing or optional information

When optional information is absent, the screen should use an approved fallback, clearly identified placeholder, or omit the field. It must not fabricate product-specific data.

---

## 10. Related-Product Navigation Boundary

Related-product navigation is not supported by an approved route or identifier contract and remains out of scope.

- Related-product cards must remain presentation-only.
- No related-product ID, route, tap handler, or navigation action is introduced.
- If related-product navigation is later required, it needs a separate approval, stable IDs, shared data, and its own route contract.

This boundary must be preserved during reconciliation and implementation.

---

## 11. Responsibility and Ownership Matrix

| Responsibility | Owner | Consumers / collaborators | Notes |
|---|---|---|---|
| Shared product model | Existing application data layer; not Unit 001.006 | Home, Catalogue, Product Details | Project Owner approved: shared Product model and local data source belong in the existing application data layer. Unit 001.006 remains presentation-only. |
| Product identity | Data layer, owner to be assigned | `002.004`, `002.001`, `001.007` | Stable `String` IDs; not derived from display text. |
| Catalogue presentation | `001.006` | `002.003`, `002.004` | Presentation-only; no navigation. |
| Catalogue browsing state | `002.003` | `001.006`, `002.001` | Temporary in-memory state. |
| Product selection | `002.004` | `001.006`, `002.001` | Passes selected product ID. |
| Selected product ID transfer | `002.004` | `002.001`, `001.007` | ID handoff only. |
| Route registration and navigation | `002.001` | `002.004`, `001.007`, `002.003` | Owns route, parameters, stack, back navigation. |
| Product Details product resolution | `001.007` | `002.001`, shared data source | Receives `productId`; resolves product. |
| Product Details presentation | `001.007` | `002.004`, `002.003` | Owns visual presentation. |
| Catalogue state and scroll preservation | `002.003` state requirement; `001.006` scroll implementation; `002.001` stack | `001.007` | Temporary state; no persistence. |

### Unit boundaries

- `001.006`: catalogue presentation only.
- `002.003`: catalogue browsing state and behaviour.
- `002.004`: product selection and selected product ID handoff.
- `002.001`: navigation and route management.
- `001.007`: Product Details presentation and product resolution.

No responsibility is transferred between units without this record identifying the reason and the approval required.

---

## 12. Interfaces and Data Contracts Between Affected Components

### Shared product model

```text
Product
- id: String
- name: String
- detail: String
- price: String
- available: bool
- optional approved fields only when genuine data exists
```

### Shared data source

- `Product? getProductById(String id)`
- `List<Product> getCatalogueProducts()` or equivalent
- Local/mock implementation only
- No API, backend, database, or remote service

### Route contract

- Path: `/product/:productId`
- Parameter: `productId`, non-empty `String`
- Validation: missing/empty/invalid/unresolved ID returns `RouteNotFoundScreen`
- Registration and stack behaviour owned by `002.001`

### Selection contract

- Catalogue card reports selection through an approved presentation callback.
- `002.004` receives the selected product and obtains its ID.
- `002.004` passes the ID to the `002.001` navigation action.
- The card does not navigate.

### Product Details contract

- `ProductDetailsScreen({required this.productId, super.key})`
- Resolve product from shared data source.
- Display available product fields.
- Missing/invalid/unresolved ID returns `RouteNotFoundScreen`.
- No fallback to hardcoded sample product.
- `ProductDetailsViewModel` remains selected variation, selected pack size, and quantity state only.

### State contract

- Preserve `selectedCategory`, `searchText`, `sortOption`, approved filters, and catalogue scroll position.
- Temporary in-memory state only.
- No global state or persistence.
- Restore catalogue context on catalogue-origin back navigation.

---

## 13. Impacted Units and Required Specification Changes

| Unit | Impact | Required specification change |
|---|---|---|
| `002.001` | Route, parameter, stack, back navigation | Already amended; implementation authorisation still required. |
| `002.004` | Selection and ID handoff | Already amended; implementation authorisation still required. |
| `002.003` | Catalogue state and scroll preservation | Already amended; implementation authorisation still required. |
| `001.007` | Screen-side identity, data mapping, field availability | Already amended; implementation authorisation still required. |
| `001.006` | Presentation boundary and possible card callback/shared component | Clarification amended; any card interaction change requires explicit approval. |
| Data layer | Shared product model and data source | Ownership assignment and scope amendment required before implementation. |

No new project unit is recommended. The shared data source should be introduced in the existing data layer under an explicitly assigned owner.

---

## 14. Approved Architectural Decisions (2026-12-30)

1. **Shared Product model and local data source — Project Owner Approved.** They belong in the existing application data layer. Ownership is not assigned to Unit 001.006, which remains presentation-only.
2. **Catalogue-card interaction mechanism — Project Owner Approved.** Catalogue cards use a selection callback. Unit 002.004 owns selection and product ID handoff. Unit 002.001 owns navigation.
3. **Product Details unavailable fields — Project Owner Approved.** Product Details must use genuine available product data. Unavailable product-specific fields must be omitted rather than fabricated.
4. **Product Details opens above the existing application shell — Project Owner Approved.** Verify catalogue-state preservation first; add `PageStorageKey` only if verification demonstrates it is necessary.
5. **Related-product navigation — Project Owner Approved.** It remains blocked and presentation-only pending separate approval.

### Approved ownership boundaries

- `002.001`: route registration, route parameters, navigation stack and back navigation.
- `002.003`: catalogue browsing-state preservation requirement.
- `001.006`: catalogue presentation and any necessary catalogue-specific scroll implementation.
- `002.004`: product selection and selected product ID handoff.
- `001.007`: Product Details product resolution and presentation.
- Shared Product model/data source: existing application data layer, without assigning it to `001.006`.

---

## 15. Decisions Resolvable Within Existing Approved Requirements

- Route parameter type is `String`, based on existing order/package route conventions.
- Route registration and validation follow the existing `GoRouter` pattern.
- Missing/invalid/unresolved IDs return `RouteNotFoundScreen`.
- Product Details weight and quantity remain local UI state.
- No API, backend, database, or remote service is introduced.
- No global state or persistence is introduced.
- No new unit is created.

---

## 16. Architectural Risks and Unresolved Blockers

- **Product identity ownership is unresolved.** Without assignment, the shared data source cannot be safely introduced.
- **Catalogue-card interaction requires a scope decision.** `001.006` remains presentation-only.
- **Product Details field gaps may leave the UI incomplete.** Unavailable fields must not be fabricated.
- **Scroll preservation depends on route/stack behaviour.** It must be verified, not assumed.
- **Related-product navigation could be accidentally introduced.** It must remain blocked.
- **Existing tests assert hardcoded Product Details content.** They will require updates only after implementation is separately authorised.

---

## 17. Architecture Readiness Assessment for Specification Reconciliation

The architectural recommendations are complete and coherent. The Project Owner has approved the five architectural decisions and both ownership corrections recorded in section 14. The affected units have clear ownership boundaries, interfaces, and data contracts.

**ARCHITECTURE APPROVED — READY FOR SPECIFICATION RECONCILIATION**

Architecture approval date: 2026-12-30.

**Separate approval record:** The Project Owner approved the architectural decisions in §14 on 2026-12-30. This architectural approval is recorded separately from the Project Owner's 2026-12-30 approval of the five proposed specification amendments (`docs/specs/proposals/PROJECT-OWNER-APPROVAL-DECISION.md`). It establishes architecture, ownership boundaries and interfaces only; it does **not** authorise implementation.

This record remains an architectural decision document. It does not authorise implementation. Implementation prerequisites and separate implementation authorisation remain outstanding.
