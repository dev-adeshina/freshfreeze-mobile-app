# Project Owner Approval Document — Catalogue to Product Details Navigation Amendment Package

**Status: Approved with Conditions — Proposed Amendments Accepted (2026-12-30); Implementation Not Authorised**

This document consolidates five proposed amendments for one coordinated Project Owner decision. The Project Owner approved the five proposed specification amendments on 2026-12-30, subject to the conditions, boundaries and outstanding decisions recorded in the affected canonical specifications and `ARCHITECTURAL-DECISION-RECORD.md` (`ADR-NAV-001`). This document records that approval outcome; it does not itself modify canonical specifications and does not authorise implementation. The five source proposals remain separate proposal documents and each records the same approval outcome and date in its review record.

| Field | Details |
|---|---|
| Document ID | PO-APPROVAL-NAV-001 |
| Package proposals | PROP-002.001-NAV-001, PROP-002.004-CAT-001, PROP-002.003-CTX-001, PROP-001.007-ID-001, PROP-001.006-BOUND-001 |
| Date | 2026-12-30 |
| Status | Approved with Conditions — Proposed Amendments Accepted (2026-12-30); Implementation Not Authorised |
| Approval date | 2026-12-30 |
| Prepared by | AI assistant, documentation-only |

---

## 1. Purpose and Approval Boundary

This document lets the Project Owner review and decide the entire amendment package in one pass.

It consolidates five proposed amendments into one coordinated approval package. It does not rewrite or expand their scope.

Approval of this document means approval of the proposed specification amendments only. It does **not** authorise implementation. Implementation authorisation, completion, and acceptance are separate later steps.

- **Approval of proposed specification amendments:** decides whether the proposed requirements, wording, ownership statements, and acceptance criteria are accepted into the relevant specifications.
- **Authorisation to implement:** a later decision that permits implementation under the approved specifications.
- **Completion and acceptance of implementation:** a later verification and Project Owner acceptance of implemented work.

Approving this document does not authorise implementation.

---

## 2. Proposals Submitted for Approval

| Proposal ID | Filename | Affected unit | Purpose |
|---|---|---|---|
| PROP-002.001-NAV-001 | `002.001-navigation-and-application-shell-interactions-route-amendment-proposal.md` | 002.001 | Define the Product Details route, route parameter, navigation-stack, and back-navigation contract. |
| PROP-002.004-CAT-001 | `002.004-product-details-and-selection-state-catalogue-navigation-amendment-proposal.md` | 002.004 | Add catalogue-product selection and ID passing, separate from suggested-item `FR-011`. |
| PROP-002.003-CTX-001 | `002.003-home-and-catalogue-browsing-state-context-preservation-amendment-proposal.md` | 002.003 | Preserve and restore catalogue context, including scroll position, for catalogue-origin navigation. |
| PROP-001.007-ID-001 | `001.007-product-details-ui-identity-contract-amendment-proposal.md` | 001.007 | Define the screen-side product-identity contract and safe not-found behaviour. |
| PROP-001.006-BOUND-001 | `001.006-product-catalogue-ui-navigation-boundary-clarification-proposal.md` | 001.006 | Clarify that product-card navigation is not authorised under `001.006` and remains presentation-only. |

### Summary of changes

- **002.001:** proposes `/product/:productId`, route constant `AppRoutes.product`, proposed route name `productDetails`, non-empty `String` `productId`, validation, safe fallback, catalogue-tab/stack behaviour, and catalogue-origin back navigation.
- **002.004:** proposes `FR-014` for catalogue-product selection, `FR-015` for passing the selected product ID, and `FR-016` distinguishing catalogue-product navigation from suggested-item `FR-011`. Related-product navigation is not proposed.
- **002.003:** proposes `FR-006`–`FR-008` for catalogue context preservation and restoration using temporary in-memory state, with no global state, persistence, or additional browsing features.
- **001.007:** proposes `FR-009`–`FR-013` for receiving, resolving, and displaying the supplied product ID, safe not-found behaviour, no hardcoded main-product substitution, and presentation-only boundaries.
- **001.006:** proposes a boundary clarification only. It does not add navigation, change scope, or require source-code changes.

---

## 3. Consolidated Decisions for Project Owner Approval

### Decision 1 — Navigation ownership and route contract

- **Recommended option:** `002.004` owns catalogue-product selection and passing the selected product ID; `002.001` owns route registration, route parameters, the navigation stack, and back navigation; `001.007` owns displaying the selected product.
- **Why:** this matches the audit ownership conclusion and removes duplicate/conflicting ownership.
- **Alternative:** assign route registration and card navigation to the same unit, but that would conflict with the existing `002.001` route/navigation scope and `001.006` presentation boundary.
- **Required for:** specification approval.

### Decision 2 — Product ID type and identity handoff

- **Recommended option:** the selected product is identified by a stable `String` product ID, passed from `002.004` through the `002.001` route to `001.007`, which receives and displays it.
- **Why:** existing order/package detail flows use `String` ids and `RouteNotFoundScreen` for unresolved ids.
- **Alternative:** pass a full product object, but that is not supported by the existing route-parameter convention and would require a new data contract.
- **Required for:** specification approval; the actual stable ID remains an implementation prerequisite.

### Decision 3 — Route structure and navigation-stack behaviour

- **Recommended option:** the catalogue remains a tab inside `/shell`; Product Details is pushed as a separate route above the shell; the shell/catalogue remains mounted; no new tab, shell, or nested route is introduced.
- **Why:** this mirrors existing order/package detail pushes and avoids changing the approved shell structure.
- **Alternative:** make the catalogue a nested route, but that would alter the approved application shell/navigation architecture.
- **Required for:** specification approval.

### Decision 4 — Catalogue-origin back-navigation

- **Recommended option:** in-app back and system back pop the Product Details route and return to the catalogue tab for catalogue-origin navigation; state preservation follows `002.003`.
- **Why:** this is consistent with existing detail-screen back behaviour and platform conventions.
- **Alternative:** use `context.go` replacement, but that could replace the route stack and risk losing catalogue state.
- **Required for:** specification approval.

### Decision 5 — Product Details not-found behaviour

- **Recommended option:** missing, empty, invalid, or unresolved `productId` displays a safe fallback (`RouteNotFoundScreen` or approved equivalent), does not crash, does not make API requests, and does not substitute hardcoded `"Boneless Beef"` or preview/sample content.
- **Why:** this matches existing detail-screen patterns and `002.001 FR-006`/`FR-007`.
- **Alternative:** a dedicated Product Details not-found state, but that would require an additional approved visual/design decision.
- **Required for:** specification approval.

### Decision 6 — Temporary catalogue-state and scroll preservation

- **Recommended option:** preserve selected category, search query, applied filters if any approved filter options exist, selected sort option, and catalogue scroll position using temporary in-memory state. No global state, persistent storage, or additional browsing features are introduced.
- **Why:** this matches `002.003 §8.2`/`§8.3` and the task boundary.
- **Alternative:** persistent storage or a global provider, but that is out of scope and would introduce new state architecture.
- **Required for:** specification approval; the exact scroll-preservation mechanism remains an implementation prerequisite.

### Decision 7 — `001.006` catalogue interaction boundary and approved wording

- **Recommended option:** `001.006` governs catalogue presentation only. Product-card navigation is not authorised under `001.006`. The clarification wording is approved as proposed.
- **Why:** `001.006 §2.2`, `§9`, `FR-016`, and `AC-014`/`AC-015` forbid adding navigation destinations or product actions not already defined by approved requirements/routes.
- **Alternative:** retain the undefined “already-approved navigation affordance” phrase, but that leaves the boundary ambiguous.
- **Required for:** specification approval.

### Decision 8 — Catalogue-card interaction mechanism

- **Recommended option:** the mechanism must be decided before implementation; possible options are a narrowly approved presentation callback in `001.006`, a shared card/component outside `001.006`, or another approved mechanism.
- **Why:** the catalogue card is a private presentation widget in `001.006`, which remains presentation-only.
- **Alternative:** silently authorise `001.006` to add navigation, but that would expand its approved scope.
- **Required for:** implementation, not for amendment approval.

### Decision 9 — Product Details data-field mapping

- **Recommended option:** confirm the mapping from the shared product data to the existing Product Details visual fields before implementation. If required fields are unavailable, the affected work is blocked rather than implemented with invented data.
- **Why:** `001.007` must not invent product fields or imply unsupported attributes.
- **Alternative:** proceed with available fields only, but that may leave the screen partially populated and requires explicit acceptance.
- **Required for:** implementation, not for amendment approval.

### Decision 10 — Production ID-driven behaviour and exclusion of preview/sample mode

- **Recommended option:** the production catalogue-to-details flow is strictly ID-driven. No preview/sample mode is part of the production route or navigation contract. Any design-preview/sample mode, if needed, is a separate non-production entry point.
- **Why:** this prevents a design-preview mode from weakening the production navigation contract.
- **Alternative:** allow a preview/sample fallback when no ID is supplied, but that would weaken the ID-driven contract.
- **Required for:** specification approval.

---

## 4. Implementation Prerequisites and Ownership

These are technical prerequisites, not amendment-approval decisions. Implementation must not proceed until they are resolved.

| Prerequisite | What must be resolved | Most appropriate existing unit/area | Why implementation must not proceed until resolved |
|---|---|---|---|
| Stable product ID in catalogue product model/data | A stable identifier must be added to the catalogue product model/data and populated. No ID may be invented, and no duplicate product records may be created. | Ownership is not established by existing documentation; `001.006` governs catalogue presentation and mock/local data, while `002.003` governs browsing state and local/mock data. Project Owner assignment is required. | Without a stable ID, the route cannot resolve a catalogue product and the flow cannot be implemented or verified. |
| Shared product data source for Catalogue and Product Details | A shared catalogue product data source must be used by both the catalogue and `ProductDetailsScreen`. Existing duplicate home/catalogue mock data must not be treated as the shared source. | Ownership is not established by existing documentation; `001.006` uses approved local/mock product data, `002.003` uses local/mock data, and API integration units are draft. Project Owner assignment is required. | Without a shared source, `001.007` cannot resolve the same product that the catalogue card represents. |
| Catalogue-card interaction mechanism | The mechanism for wiring the private `001.006` presentation card must be decided: narrowly approved callback, shared component, or another approved mechanism. | `001.006` owns catalogue presentation; `002.004` owns selection/ID passing. The implementation mechanism is an unresolved cross-unit decision requiring Project Owner assignment. | `001.006` remains presentation-only and forbids adding navigation/product actions not already approved. |
| Scroll-preservation mechanism | The exact mechanism for retaining catalogue scroll position must be resolved: mounted shell/`IndexedStack`, widget-level scroll controller, or `PageStorageKey`. | `001.006` owns catalogue scroll presentation/implementation; `002.001` owns route/stack behaviour; `002.003` owns catalogue state. Coordination is required, with `001.006` as the primary scroll owner. | The requirement and acceptance criterion require scroll preservation; an unresolved mechanism means the criterion is not met. |
| Available product fields and mapping to Product Details | The mapping from shared product data to the existing Product Details visual fields must be confirmed. Missing fields must be recorded as gaps rather than invented. | `001.007` owns visual presentation; API/data integration is associated with draft Unit 003 specifications. Ownership is not fully established, so Project Owner assignment is required. | `001.007` must not invent product fields or imply unsupported attributes. |

---

## 5. Approval Outcome

**Confirmed Project Owner decision (2026-12-30):** the five proposed specification amendments were approved on 2026-12-30, subject to the conditions, boundaries and outstanding decisions recorded in the affected canonical specifications and in `ARCHITECTURAL-DECISION-RECORD.md` (`ADR-NAV-001`). This is **specification-amendment approval only** and does **not** authorise implementation.

- [ ] Approved — Proposed Amendments Accepted
- [x] Approved with Conditions (conditions stated below)
- [ ] Returned for Revision — further proposal changes required
- [ ] Not Approved

Project Owner decision:

```text
Approved with Conditions — the five proposed specification amendments (PROP-002.001-NAV-001, PROP-002.004-CAT-001, PROP-002.003-CTX-001, PROP-001.007-ID-001, PROP-001.006-BOUND-001) are accepted as approved specification amendments only. This decision does not authorise implementation.
```

Conditions or comments:

```text
Approval is subject to the conditions, scope boundaries, implementation prerequisites and outstanding decisions already recorded in the affected canonical specifications and in ADR-NAV-001. No additional conditions are recorded in this approval document, and no unresolved question is claimed to be decided here.
```

Date:

```text
2026-12-30
```

### Separate architectural approval record

`ARCHITECTURAL-DECISION-RECORD.md` (`ADR-NAV-001`) records **ARCHITECTURE APPROVED — READY FOR SPECIFICATION RECONCILIATION** with architecture approval date **2026-12-30**. The Project Owner approved the architectural decisions in ADR-NAV-001 §14 separately from the five proposed specification amendments above. Architectural approval establishes architecture, ownership boundaries and interfaces; it does **not** authorise implementation.

---

## 6. Post-Approval Sequence

The approval sequence for the amendment package is:

1. Project Owner approves or returns the amendment package.
2. Approved amendments are reconciled into the relevant canonical specifications.
3. Outstanding implementation prerequisites are assigned and resolved.
4. Individual implementation authorisation is obtained where required.
5. Implementation, testing, and acceptance proceed under the approved specifications.

The 2026-12-30 approval outcome recorded in §5 establishes step 1, and the approved amendments are reconciled into the affected canonical specifications (step 2). This document does not establish that steps 3–5 have occurred. Approval of this document and the architectural decisions in ADR-NAV-001 does not authorise implementation.

---

## Scope Boundary

Related-product navigation remains out of scope and blocked pending a separate decision. No proposal in this package authorises, implements, or implies readiness for related-product navigation.
