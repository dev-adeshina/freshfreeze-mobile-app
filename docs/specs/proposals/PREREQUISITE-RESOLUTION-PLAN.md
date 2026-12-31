# Prerequisite Resolution Plan — Catalogue to Product Details Navigation

**Status: Investigation and Recommendation Document — Approval Context Reconciled (2026-12-30)**

This document records the investigation of the five implementation prerequisites for the approved Catalogue-to-Product-Details navigation amendment package. It does not modify any canonical specification, source code, test, tracker, or completion record, and it does not authorise implementation.

> **Approval-history reconciliation (2026-12-30):** The five proposed amendments referenced in this investigation and the architectural decisions in `ARCHITECTURAL-DECISION-RECORD.md` (`ADR-NAV-001`) were approved by the Project Owner on 2026-12-30 (see `PROJECT-OWNER-APPROVAL-DECISION.md`). This document remains the original investigation record; its prerequisite findings, readiness classifications and outstanding questions are preserved as written at investigation time. ADR-NAV-001 §14 records approved architectural decisions for some of these items, while no unresolved question in this document is claimed to be decided here. Neither specification-amendment approval nor architectural approval authorises implementation.

| Field | Details |
|---|---|
| Document ID | PREREQ-NAV-001 |
| Related amendments | PROP-002.001-NAV-001, PROP-002.004-CAT-001, PROP-002.003-CTX-001, PROP-001.007-ID-001, PROP-001.006-BOUND-001 |
| Date | 2026-12-30 |
| Status | Investigation and Recommendation Document — Approval Context Reconciled (2026-12-30) |
| Prepared by | AI assistant, documentation-only |

---

## 1. Executive Summary

The approved amendment package defines the intended catalogue-to-Product-Details flow, but implementation is not yet ready. Five prerequisites remain unresolved:

1. **Stable product ID:** the current catalogue and home product models have no stable identifier.
2. **Shared product data source:** Home and Catalogue use separate, duplicated, id-less mock product records. Product Details uses unrelated hardcoded data.
3. **Catalogue-card interaction mechanism:** the catalogue card is presentation-only and has no tap handler. Introducing interaction without expanding `001.006` requires an explicit decision.
4. **Scroll-preservation mechanism:** the catalogue uses a single `ListView` without a controller or `PageStorageKey`; preservation depends on the approved route/stack behaviour.
5. **Product Details data-field mapping:** several visible Product Details fields are not represented in existing product data.

The navigation flow is **not implementation-ready**. The prerequisites require Project Owner decisions, and some require specification amendment or explicit authorisation before implementation.

---

## 2. Repository Files Inspected

### Specifications

- `docs/specs/units/002.001-navigation-and-application-shell-interactions.md`
- `docs/specs/units/002.004-product-details-and-selection-state.md`
- `docs/specs/units/002.003-home-and-catalogue-browsing-state.md`
- `docs/specs/units/001.007-product-details-ui.md`
- `docs/specs/units/001.006-product-catalogue-ui.md`
- `docs/specs/units/001.005-home-screen-ui.md`
- `docs/specs/units/001.003-application-shell-and-navigation-presentation.md`
- `docs/specs/units/002-ui-interactions-and-application-state.md`
- `docs/ARCHITECTURE.md`
- `docs/CODING_STANDARDS.md`

### Implementation and data

- `lib/core/config/app_router.dart`
- `lib/ui/core/widgets/app_shell.dart`
- `lib/ui/features/catalogue/catalogue_screen.dart`
- `lib/ui/features/catalogue/view_models/catalogue_browsing_view_model.dart`
- `lib/ui/features/product_details/product_details_screen.dart`
- `lib/ui/features/product_details/view_models/product_details_view_model.dart`
- `lib/ui/features/home/home_screen.dart`
- `lib/ui/features/orders/order_detail_screen.dart`
- `lib/ui/features/packages/promotional_packages_screen.dart`

### Tests

- `test/catalogue_screen_test.dart`
- `test/product_details_screen_test.dart`
- `test/catalogue_browsing_test.dart`

---

## 3. Current Architecture and Implementation Findings

### Verified facts

- `AppRoutes` defines `/order/:orderId` and `/package/:packageId`, but no `/product` route (`app_router.dart:100-115`).
- `OrderDetailScreen` and `PromotionalPackageDetailsScreen` accept a `String` id, resolve from local mock data, and return `RouteNotFoundScreen` when unresolved (`order_detail_screen.dart:14-31`, `promotional_packages_screen.dart:384-404`).
- `AppShell` uses `IndexedStack` for Home, Shop/Catalogue, Cart, Orders, and Account; the catalogue is a tab, not a route (`app_shell.dart:61-71`).
- `CatalogueScreen` uses a single `ListView` with no `ScrollController` or `PageStorageKey` (`catalogue_screen.dart:28-59`).
- `_ProductCard` is a private `StatelessWidget` that returns `AppCard` with no `onTap`, `GestureDetector`, or `InkWell` (`catalogue_screen.dart:401-408`).
- `CatalogueProductMock` has only `name`, `detail`, `price`, and `available`; it has no `id` (`catalogue_browsing_view_model.dart:160-171`).
- `HomeScreen` uses a separate `_ProductMock` with only `name`, `detail`, and `price`; it has no `available` field and no id (`home_screen.dart:116-125`).
- Home and Catalogue product lists are duplicated and differ (`home_screen.dart:141-172`, `catalogue_browsing_view_model.dart:121-159`).
- `ProductDetailsScreen` takes only `{super.key}` and hardcodes `"Boneless Beef"` (`product_details_screen.dart:16-17,396`).
- Product Details has hardcoded main-product data, hardcoded related products, hardcoded assurance values, hardcoded availability/delivery text, and no product model or not-found state.
- `ProductDetailsViewModel` owns only weight and quantity state; it does not own product data (`product_details_view_model.dart:10-56`).
- There is no shared product repository, service, or provider in the data layer.
- Product Details tests currently assert the hardcoded `"Boneless Beef"` content (`test/product_details_screen_test.dart:14-17`).

---

## 4. Prerequisite A — Stable Product ID

### Current state

- `CatalogueProductMock` has no stable identifier.
- `HomeScreen._ProductMock` also has no stable identifier.
- Home and Catalogue use separate mock classes and duplicated product records.
- No existing product ID is available for routing.

### Gap

The approved route requires a non-empty product identifier, but the current product models cannot provide one. A stable ID must be added to the catalogue product model/data and populated. It cannot be invented or derived from display text.

### Recommended solution

Add a stable `String` product ID to the catalogue product model and populate it in the catalogue product data. Reuse the same ID in any shared data source. Do not use product names or display text as identifiers.

### Responsible unit or area

No existing unit is clearly assigned ownership of product identity. `001.006` uses product data for catalogue presentation, and `002.003` uses it for browsing state. Project Owner assignment is required.

### Dependencies

- Shared product data source (Prerequisite B).
- Catalogue-card interaction mechanism (Prerequisite C), because the ID must be passed when a card is selected.
- Product Details data-field mapping (Prerequisite E), because the ID must resolve to the same product.

### Approval / amendment status

- **Requires Project Owner Decision:** ownership of the product ID.
- **Requires Specification Amendment:** if the ID is added outside the currently approved catalogue presentation/data scope.
- **Requires Implementation:** after approval.

### Readiness classification

Requires Project Owner Decision.

---

## 5. Prerequisite B — Shared Product Data Source

### Current state

- Home obtains product data from `_featured` and `_recommended` lists in `home_screen.dart`.
- Catalogue obtains product data from `_catalogueProducts` in `CatalogueBrowsingViewModel`.
- Product Details contains unrelated hardcoded main-product and related-product data.
- There is no shared repository, service, provider, or common product model.
- Architecture documentation identifies `data/models`, services, and repositories as the intended data layer, but no product data source exists.

### Gap

Product Details cannot access the same product records used by Home and Catalogue. A shared data source is required for identity resolution and consistent presentation.

### Recommended solution

Introduce a shared local catalogue product model and data source under the data layer, consistent with the existing local/mock-data architecture. The catalogue and Product Details should reference the same source. No API, backend, database, or external service should be introduced unless separately authorised.

### Responsible unit or area

Ownership is not established by existing documentation. `001.006` uses product data for catalogue presentation, `002.003` uses it for browsing state, and Unit 003 covers future API integration. Project Owner assignment is required.

### Dependencies

- Stable product ID (Prerequisite A).
- Product Details data-field mapping (Prerequisite E).

### Approval / amendment status

- **Requires Project Owner Decision:** ownership of the shared data source.
- **Requires Specification Amendment:** if a shared data model/source is introduced beyond currently approved local/mock data.
- **Requires Implementation:** after approval.

### Readiness classification

Requires Project Owner Decision.

---

## 6. Prerequisite C — Catalogue-Card Interaction Mechanism

### Current state

- `_ProductCard` is private to `catalogue_screen.dart` and returns `AppCard` with no interaction callback.
- `AppCard` supports `onTap` in existing order/package card patterns.
- `001.006` explicitly forbids adding navigation destinations or product actions not already defined by approved requirements/routes.
- `002.004` owns catalogue-product selection and ID passing.
- `002.001` owns route registration, route parameters, stack, and back navigation.

### Gap

There is no approved mechanism for connecting the catalogue card to the selection/ID handoff without expanding `001.006` scope or introducing navigation behaviour without approval.

### Recommended solution

Use the smallest suitable presentation mechanism: introduce an optional interaction callback on the catalogue card or a shared card/component outside `001.006`. The callback itself must not perform navigation; `002.004` passes the selected ID, and `002.001` owns the route/stack. The exact mechanism requires explicit Project Owner approval.

### Responsible unit or area

- `001.006`: catalogue presentation boundary.
- `002.004`: selection and ID handoff.
- `002.001`: route/stack.

The implementation mechanism is a cross-unit decision requiring Project Owner approval.

### Dependencies

- Stable product ID (Prerequisite A).
- Shared product data source (Prerequisite B).
- `001.006` boundary clarification (approved).

### Approval / amendment status

- **Requires Project Owner Decision:** mechanism selection.
- **Requires Specification Amendment:** if the mechanism changes `001.006` scope or introduces a new shared component.
- **Requires Implementation:** after approval.

### Readiness classification

Requires Project Owner Decision.

---

## 7. Prerequisite D — Scroll-Preservation Mechanism

### Current state

- The catalogue uses a single `ListView` with no `ScrollController` or `PageStorageKey`.
- The catalogue is a tab inside `IndexedStack`.
- The proposed route pushes Product Details above the shell, so the shell/catalogue can remain mounted.
- `002.003` requires preservation of catalogue scroll position for catalogue-origin navigation.
- `001.006` owns catalogue presentation, including scroll presentation/implementation.
- `002.001` owns route/stack behaviour.
- `002.003` owns catalogue browsing state.

### Gap

No scroll-preservation mechanism is currently implemented. The approved requirement is clear, but the exact mechanism and ownership must be confirmed.

### Recommended solution

Use the simplest reliable approach: push Product Details above the shell so the catalogue remains mounted, allowing the existing `ListView` to retain its scroll position through temporary widget state. If explicit preservation is required, `001.006` may add a `PageStorageKey` or scroll controller within its presentation scope. Do not introduce global state or persistence.

### Responsible unit or area

- `001.006`: catalogue scroll presentation/implementation.
- `002.001`: route/stack behaviour.
- `002.003`: catalogue state preservation.

### Dependencies

- Route structure and push-over-shell decision (`002.001`).
- Catalogue-state preservation requirement (`002.003`).

### Approval / amendment status

- **Requires Project Owner Decision:** only if an explicit scroll controller/`PageStorageKey` is required.
- **Requires Implementation:** the chosen mechanism.
- **No specification amendment is required** if preservation is achieved through the approved push-over-shell behaviour.

### Readiness classification

Requires Implementation, subject to the route/stack decision.

---

## 8. Prerequisite E — Product Details Data-Field Mapping

### Current Product Details fields and availability

| Product Details field | Existing data field | Available? | Proposed source | Notes |
|---|---|---|---|---|
| Product name | `CatalogueProductMock.name`; `HomeScreen._ProductMock.name` | Yes, duplicated | Shared catalogue product data source | Existing values differ only by duplication. |
| Product price | `CatalogueProductMock.price`; `HomeScreen._ProductMock.price` | Yes, duplicated | Shared catalogue product data source | Existing values differ only by duplication. |
| Product detail/attributes | `CatalogueProductMock.detail`; `HomeScreen._ProductMock.detail` | Partially | Shared catalogue product data source | Home and catalogue detail text differs; Product Details uses different hardcoded attributes. |
| Availability | `CatalogueProductMock.available` | Partial | Shared catalogue product data source | Home product model has no availability field. Product Details hardcodes “In Stock”. |
| Product image | None in `CatalogueProductMock` or `_ProductMock`; `AppImageContainer` placeholder only | No | Not available from existing product data | Requires approved image/asset source or placeholder convention. |
| Description | None in product models; hardcoded in Product Details | No | Not available from existing product data | Requires approved content source. |
| Category | None in product models; Product Details hardcodes “FROZEN MEAT” | No | Not available from existing product data | Category is a UI label/chip state, not a product-model field. |
| Weight/options | `ProductDetailsViewModel.weightOptions` fixed list | No product-specific options | Product Details UI only | No product-specific option data exists. |
| Assurance row | Hardcoded in Product Details | No | Not available from existing product data | Requires approved content or remains static UI. |
| Availability/delivery text | Hardcoded in Product Details | No | Not available from existing product data | Requires approved content or remains static UI. |
| Related products | Hardcoded `_RelatedProductMock` list | No shared data/id | Not available from catalogue data | Related-product navigation is out of scope and blocked. |
| Rating | Hardcoded in Product Details | No | Not available from existing product data | Requires approved data or remains static UI. |
| Quantity | `ProductDetailsViewModel._quantity` | Yes, local UI state | Product Details UI state | Not product data. |

### Gap

Only name, price, partial detail, and partial availability are available from existing catalogue product data. Several visible fields are hardcoded and have no existing data source. They must not be invented.

### Recommended solution

Use the shared product data source for all fields it can legitimately provide. For unavailable fields, either retain clearly identified static UI content where permitted by `001.007`, or record the gap and request a separate decision. Do not fabricate product information.

### Responsible unit or area

- `001.007`: visual presentation and field usage.
- `003.004` (draft, not approved): future API product-details integration, if authorised.

Ownership of the data-field contract is not fully established; Project Owner assignment is required.

### Dependencies

- Stable product ID (Prerequisite A).
- Shared product data source (Prerequisite B).

### Approval / amendment status

- **Requires Project Owner Decision:** unavailable fields and whether static UI content remains.
- **Requires Implementation:** mapping available fields.
- **No specification amendment is required** for available fields; unavailable fields require an explicit decision.

### Readiness classification

Requires Project Owner Decision for unavailable fields; Requires Implementation for available fields.

---

## 9. Cross-Unit Dependency and Ownership Matrix

| Prerequisite | Owner | Consumers | Decision required? | Technical detail resolvable within approved scope? | Change requiring amendment/authorisation? |
|---|---|---|---|---|---|
| Stable product ID | Not established; `001.006` uses product data, `002.003` uses browsing data | `002.001`, `002.004`, `001.007` | Yes | No | Yes |
| Shared product data source | Not established; candidate areas are `001.006`, `002.003`, and future Unit 003 data integration | `002.004`, `001.007`, `002.003` | Yes | No | Yes |
| Catalogue-card interaction mechanism | `001.006` presentation boundary plus `002.004` selection/ID handoff | `002.001`, `002.004`, `001.007` | Yes | No | Yes |
| Scroll-preservation mechanism | `001.006` scroll presentation, with `002.001` stack and `002.003` state coordination | `002.003`, `001.007` | Possibly | Yes, if push-over-shell is used | No, unless an explicit controller/key is added |
| Product Details data-field mapping | `001.007` presentation; data ownership not established | `001.007`, `002.004` | Yes for unavailable fields | Yes for available fields | Yes for unavailable or new fields |

### Approved responsibility preservation

- `002.004`: catalogue-product selection and selected product ID handoff.
- `002.001`: route registration, route parameters, navigation stack, and back navigation.
- `001.007`: Product Details product resolution and presentation.
- `002.003`: browsing-state and catalogue-context preservation.
- `001.006`: catalogue presentation boundary.

No responsibility is reassigned by this investigation.

---

## 10. Recommended Resolution Plan

### A. Stable product ID

1. **Current state:** `CatalogueProductMock` and `_ProductMock` have no `id`; Home and Catalogue use separate duplicated mock records.
2. **Gap:** no stable identifier exists for routing or identity resolution.
3. **Recommended solution:** add a stable `String` ID to the catalogue product model and populate it in a shared data source; do not derive IDs from display text.
4. **Responsible unit or area:** Project Owner assignment required; candidate areas are `001.006` and `002.003`.
5. **Dependencies:** shared data source, card interaction, Product Details mapping.
6. **Project Owner approval required:** yes.
7. **Canonical specification change required:** yes, if product identity is added outside currently approved scope.
8. **Can be implemented within existing approved scope:** no.

### B. Shared product data source

1. **Current state:** Home and Catalogue use separate local mock lists; Product Details uses unrelated hardcoded data; no repository or provider exists.
2. **Gap:** no shared source for catalogue and Product Details.
3. **Recommended solution:** introduce a shared local catalogue product model and data source under the data layer, consistent with the local/mock architecture.
4. **Responsible unit or area:** Project Owner assignment required; candidate areas are `001.006`, `002.003`, and future Unit 003 data integration.
5. **Dependencies:** stable product ID and field mapping.
6. **Project Owner approval required:** yes.
7. **Canonical specification change required:** yes, if a shared data source is introduced beyond currently approved local/mock data.
8. **Can be implemented within existing approved scope:** no.

### C. Catalogue-card interaction mechanism

1. **Current state:** `_ProductCard` is private and has no interaction callback. `AppCard` supports `onTap` in existing patterns.
2. **Gap:** no approved mechanism connects the card to selection/ID handoff.
3. **Recommended solution:** use an optional interaction callback or a shared card/component outside `001.006`; the callback must not perform navigation.
4. **Responsible unit or area:** `001.006` presentation boundary plus `002.004` selection/ID handoff, with Project Owner decision on the mechanism.
5. **Dependencies:** stable product ID and shared data source.
6. **Project Owner approval required:** yes.
7. **Canonical specification change required:** yes, if the mechanism changes `001.006` scope or introduces a shared component.
8. **Can be implemented within existing approved scope:** no.

### D. Scroll-preservation mechanism

1. **Current state:** the catalogue uses a single `ListView` with no controller or `PageStorageKey`; the shell uses `IndexedStack`.
2. **Gap:** no explicit scroll-preservation mechanism is implemented.
3. **Recommended solution:** push Product Details above the shell so the catalogue remains mounted and retains temporary widget state; use a `PageStorageKey` or scroll controller only if explicit preservation is required.
4. **Responsible unit or area:** `001.006` scroll presentation, coordinated with `002.001` and `002.003`.
5. **Dependencies:** route structure and push-over-shell decision.
6. **Project Owner approval required:** only if an explicit scroll controller or `PageStorageKey` is required.
7. **Canonical specification change required:** no, if preservation is achieved through the approved push-over-shell behaviour.
8. **Can be implemented within existing approved scope:** yes, for the push-over-shell approach.

### E. Product Details data-field mapping

1. **Current state:** name, price, partial detail, and partial availability exist in catalogue data; image, description, category, weight options, assurance, availability/delivery text, related products, and rating are hardcoded or unavailable.
2. **Gap:** several visible fields have no existing data source.
3. **Recommended solution:** map available fields from the shared data source; retain clearly identified static UI content only where permitted, or record gaps for a separate decision. Do not fabricate data.
4. **Responsible unit or area:** `001.007` presentation, with data ownership assigned by the Project Owner.
5. **Dependencies:** stable product ID and shared data source.
6. **Project Owner approval required:** yes, for unavailable fields and whether static UI content remains.
7. **Canonical specification change required:** yes, if new fields or unsupported content are introduced.
8. **Can be implemented within existing approved scope:** yes, for available fields only.

---

## 11. Decisions Requiring Project Owner Input

1. Which unit or data area owns the stable product ID and shared product data source.
2. Which unit or data area owns the shared data source and its ownership boundary.
3. Which catalogue-card interaction mechanism is approved.
4. Whether scroll preservation is achieved through mounted shell state or requires an explicit `PageStorageKey`/scroll controller.
5. Which unavailable Product Details fields remain static UI content and which require approved data or a separate decision.
6. Whether related-product navigation remains blocked or is considered in a separate amendment.

---

## 12. Specification Changes Required

- A product-identity/data-source amendment is required if the stable ID and shared data source are introduced outside currently approved catalogue presentation/browsing scope.
- A catalogue-interaction amendment is required if the approved mechanism changes `001.006` scope or introduces a shared component.
- No specification change is required for scroll preservation if the push-over-shell approach is sufficient.
- A Product Details data-field amendment is required if unavailable fields are introduced or supported.

---

## 13. Proposed Implementation Sequence After Prerequisite Approval

1. Project Owner assigns ownership for the stable product ID and shared product data source.
2. Project Owner approves the catalogue-card interaction mechanism.
3. Project Owner confirms the scroll-preservation mechanism.
4. Project Owner confirms the Product Details data-field mapping, including unavailable fields.
5. Reconcile any required specification amendments.
6. Obtain separate implementation authorisation for the approved scope.
7. Implement the route, shared data source, ID, card interaction, Product Details resolution, and state preservation.
8. Run unit/widget/navigation tests and static analysis.
9. Verify no hardcoded product substitution, no API/cart/quantity changes, and no scope expansion.
10. Submit for Project Owner acceptance.

---

## 14. Readiness Assessment

| Prerequisite | Classification |
|---|---|
| Stable product ID | Requires Project Owner Decision |
| Shared product data source | Requires Project Owner Decision |
| Catalogue-card interaction mechanism | Requires Project Owner Decision |
| Scroll-preservation mechanism | Requires Implementation, subject to the route/stack decision |
| Product Details data-field mapping | Requires Project Owner Decision for unavailable fields; Requires Implementation for available fields |

**Overall readiness:** Not implementation-ready. The five prerequisites require Project Owner decisions and, where applicable, specification amendments or explicit authorisation before implementation. No implementation is authorised by this document.

**Approval-history note (2026-12-30):** The classifications above are preserved as this investigation's original findings. The Project Owner approved the five specification amendments and the architectural decisions in ADR-NAV-001 §14 on 2026-12-30; those approvals are recorded separately in `PROJECT-OWNER-APPROVAL-DECISION.md` and `ARCHITECTURAL-DECISION-RECORD.md`. This note does not resolve the outstanding questions in §11 or §14, does not mark any implementation requirement verified, and does not authorise implementation.
