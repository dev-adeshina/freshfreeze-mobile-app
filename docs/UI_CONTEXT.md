# UI Context — Fresh Freeze

## 1. Purpose

This document defines the visual direction, user experience principles, design system, and interface conventions for the Fresh Freeze customer mobile application.

The supplied Fresh Freeze design references are the primary visual inspiration for the application. They establish the intended appearance and shopping experience across the home screen, product details, cart and checkout, and order tracking.

The implementation should follow this visual direction while respecting the application's confirmed features, API capabilities, and business rules.

This document serves as the primary UI and design reference during application development.

## 2. Design Direction

### 2.1 Overall Style

Fresh Freeze should have a modern, clean, friendly, and professional e-commerce interface.

The design should communicate:

- Freshness and food quality.
- Frozen-food storage and reliability.
- Convenience and ease of shopping.
- Trustworthy ordering and payment.
- Reliable delivery within supported locations.

The interface should feel lightweight and uncluttered, with clear visual hierarchy and intuitive interactions.

### 2.2 Visual Reference Characteristics

The supplied reference images establish these design characteristics:

- Light backgrounds, predominantly white and pale blue.
- Strong blue accents for primary actions and selected states.
- Dark navy or deep blue for important headings and text.
- Rounded cards and containers.
- Subtle shadows and borders to distinguish content sections.
- Food photography as a major part of product presentation.
- Compact, readable product information.
- Clear pricing and quantity controls.
- Consistent iconography.
- Simple bottom navigation for primary application sections.

These characteristics should be applied consistently throughout the application.

## 3. Approved Design System

The following colour palette, typography, and component conventions are approved for the initial application design system.

### 3.1 Brand Colours

| Colour | HEX | Usage |
|---|---|---|
| Primary Blue | `#0878E8` | Primary buttons, active navigation, links, and selected controls |
| Deep Blue | `#075BB5` | Pressed buttons and stronger highlights |
| Navy | `#142B4A` | Headings and important text |
| Ice Blue | `#EAF4FF` | Selected cards and highlighted sections |
| Pale Blue | `#F4F8FD` | Main application background |
| White | `#FFFFFF` | Cards and content surfaces |

### 3.2 Supporting Colours

| Colour | HEX | Usage |
|---|---|---|
| Primary Text | `#1C2D45` | General text |
| Secondary Text | `#718096` | Descriptions and supporting information |
| Border | `#DFE8F2` | Card borders and dividers |
| Success Green | `#16A36A` | Successful operations and in-stock indicators |
| Warning Amber | `#E5A323` | Warnings and pending states |
| Error Red | `#DC4545` | Errors and destructive actions |

### 3.3 Colour Usage Rules

- Use Primary Blue for important actions and selected interface elements.
- Use Deep Blue for pressed or emphasized primary elements.
- Use Navy for headings and important information.
- Use Pale Blue for the main application background.
- Use White for cards and content surfaces.
- Use supporting colours consistently for statuses and feedback.
- Maintain sufficient contrast between text and backgrounds.
- Avoid excessive use of bright colours and gradients.
- Do not communicate important information through colour alone.

Colours should be centralized in the Flutter theme rather than repeatedly hardcoded in individual widgets.

### 3.4 Typography

#### Font Family

The approved application font is **Inter**.

Inter is selected for its clean, modern appearance and readability across mobile interfaces.

Use Inter consistently throughout the application.

#### Typography Scale

| Element | Font Size | Font Weight |
|---|---:|---|
| Main screen title | 24 px | Bold (700) |
| Section heading | 18 px | SemiBold (600) |
| Product name | 16 px | SemiBold (600) |
| Body text | 14 px | Regular (400) |
| Supporting text | 12 px | Regular (400) |
| Product price | 18 px | Bold (700) |
| Main price / order total | 22 px | Bold (700) |
| Button text | 15 px | SemiBold (600) |
| Small labels | 11 px | Medium (500) |

#### Typography Rules

- Use consistent font sizes and weights across screens.
- Use stronger weights for headings, prices, and important information.
- Keep supporting text visually secondary.
- Maintain comfortable line heights.
- Avoid unnecessarily small text.
- Support text scaling where practical.
- Use the centralized Flutter typography theme.

### 3.5 Component Styling

The following component conventions are approved:

| Component | Styling |
|---|---|
| Primary buttons | Primary Blue, white text, 14 px radius |
| Cards | White surface, 14–16 px radius |
| Text fields | White or Pale Blue surface, 12 px radius |
| Product images | Rounded corners, 10–12 px radius |
| Selected options | Ice Blue background, Primary Blue border |
| Bottom navigation | White background, blue active icon |
| Status badges | Soft backgrounds using status colours |
| Dialogs | White surface, 18 px radius |

Component styling should remain consistent throughout the application.

## 4. Branding and Visual Identity

The approved Fresh Freeze visual identity is based on:

- Primary blue branding.
- Deep navy typography.
- Pale blue backgrounds.
- White content surfaces.
- Inter typography.
- Rounded and friendly components.
- Clear product photography.
- Simple and recognizable icons.
- Consistent status indicators.

The Fresh Freeze identity should be visible without overwhelming the shopping experience.

The references suggest:

- A Fresh Freeze wordmark.
- A snowflake symbol.
- Blue branding.
- A short frozen-food-related brand descriptor.

Use the official logo and brand assets when available.

Do not recreate or approximate the official logo using unrelated icons if the actual asset is available.

Brand elements may appear in:

- Splash and onboarding screens.
- Home screen header.
- Empty states.
- Loading states.
- Selected promotional sections.
- Appropriate informational areas.

The design system should be implemented through reusable Flutter theme definitions and shared UI components.

## 5. Layout and Components

### 5.1 General Layout

- Design primarily for mobile phones.
- Use consistent horizontal page padding.
- Maintain predictable spacing between sections.
- Keep content aligned to a consistent layout grid.
- Use scrollable content when necessary.
- Avoid overcrowding screens.
- Respect device safe areas and system status and navigation areas.
- Support different screen sizes without clipping or horizontal overflow.

### 5.2 Cards and Containers

Cards should generally have:

- White or pale-blue surfaces.
- Rounded corners.
- Subtle borders or shadows.
- Consistent internal padding.
- Clear separation between content and actions.

Use cards when they help group related information, such as:

- Product details.
- Cart items.
- Addresses.
- Payment options.
- Order information.
- Promotional packages.

Avoid wrapping every small element in a separate card.

### 5.3 Buttons

Primary buttons should:

- Use Primary Blue.
- Have rounded corners.
- Use clear action labels.
- Be sufficiently large for touch interaction.
- Have visually distinct disabled and loading states.

Secondary actions should use less prominent styling.

Destructive actions, such as removing an item, should be visually distinguishable without dominating the interface.

### 5.4 Icons

Use a consistent icon family throughout the application.

Icons should be simple, recognizable, and visually consistent in size and stroke weight.

Snowflake icons may be used as a recurring brand detail, especially in frozen-food-related information.

Avoid mixing unrelated icon styles.

## 6. Product Photography

Product photography is a major part of the Fresh Freeze experience.

Guidelines:

- Give product images sufficient space.
- Prefer clear, high-quality images of the actual products.
- Use consistent image proportions within product lists and grids.
- Use appropriate cropping without distorting products.
- Provide placeholders when images are missing or unavailable.
- Avoid stretching images to fill containers.
- Ensure product names and prices remain readable alongside images.

Product images should be visually prominent on product detail screens.

## 7. Navigation

The primary application navigation should follow the simple bottom-navigation approach shown in the reference images.

The proposed primary sections are:

- Home.
- Shop.
- Cart.
- Orders.
- Account.

The navigation should:

- Clearly identify the selected section.
- Use consistent icons and labels.
- Keep the number of primary destinations manageable.
- Display a cart item indicator when appropriate.
- Preserve navigation state where practical.

Additional screens should be reached through their relevant sections rather than adding every feature to the bottom navigation.

The final navigation structure should be implemented using the application's configured routing approach.

## 8. Screen Design Guidance

### 8.1 Home

The home screen should provide a clear starting point for shopping.

Reference characteristics:

- Fresh Freeze branding in the header.
- Delivery location information.
- Notification access.
- Customer account access.
- Prominent product search.
- Promotional package banner.
- Product category shortcuts.
- Popular or featured products.
- Product cards with images, names, prices, and add-to-cart actions.
- A clear primary navigation bar.

Product recommendations and promotional content must be based on available application data.

Do not invent promotional prices, stock availability, or discounts.

### 8.2 Product Catalogue

The catalogue should make it easy to browse and discover products.

Include:

- Product images.
- Product names.
- Relevant category information.
- Prices where available.
- Availability indicators where available.
- Search and category filtering.
- Clear navigation to product details.
- Convenient add-to-cart actions where supported.

The layout may use a two-column product grid on suitable screen sizes.

### 8.3 Product Details

The product detail screen should emphasize the product and its purchasing information.

Reference characteristics:

- Large product image.
- Product name and category.
- Price.
- Availability information.
- Variation or quantity selection.
- Product description.
- Related or recommended products.
- Prominent add-to-cart action.

Quantity controls must respect the minimum quantity, maximum quantity, and quantity increment supplied by the API.

Related products should be presented as suggestions. Customers must explicitly choose a product and its quantity before it is added to the cart.

### 8.4 Promotional Packages

Packages should have a clear promotional presentation.

Where available, show:

- Package name.
- Package image or suitable visual.
- Description.
- Package contents.
- Regular price and discounted price.
- Discount information.
- Availability and relevant issues.
- Package quantity selection.
- Add-to-cart action.

Do not assume that every published package is available for purchase.

Clearly communicate unavailable packages and disable purchasing when appropriate.

### 8.5 Cart

The cart should provide a clear summary of the customer's intended purchase.

Reference characteristics:

- A clear cart heading.
- Product line cards.
- Product images and names.
- Variation information.
- Quantity controls.
- Unit prices and line totals.
- Remove-item actions.
- Package lines presented distinctly from ordinary product lines.
- Cart subtotal, discounts, and total.
- Clear checkout action.

Display validation issues beside the affected cart lines.

The cart should make it easy to identify unavailable products, invalid quantities, and other purchasing issues.

The application must display server-calculated totals rather than independently calculating authoritative prices or discounts.

### 8.6 Checkout

Checkout should be straightforward and divided into understandable sections.

Suggested sections:

1. Delivery address.
2. Delivery zone and available delivery window.
3. Order summary.
4. Payment method.
5. Final order confirmation.

Use selectable cards or similarly clear controls for choices.

Delivery windows must be loaded for the selected delivery zone. Do not hardcode delivery options.

Payment methods must reflect the options supported and made available by the API.

Make important order totals easy to identify.

The final place-order action should be visually prominent and should communicate loading, success, and failure states appropriately.

### 8.7 Orders

The orders section should allow customers to review their previous and current orders.

Use clear order cards containing relevant information such as:

- Order number.
- Order date.
- Order status.
- Total amount.
- A clear action to view order details.

Use consistent status indicators throughout the application.

### 8.8 Order Details

The order details screen should organize information into clear sections:

- Order summary.
- Items and package contents.
- Delivery information.
- Payment information.
- Order status.
- Status history.
- Available actions, such as cancellation when permitted.

Only display actions that are currently allowed by the API.

### 8.9 Order Tracking

The tracking screen should follow the visual style of the supplied tracking reference, particularly its clear status presentation and timeline.

However, the actual application uses status-based tracking rather than live GPS tracking.

The screen should include:

- Order number.
- Current order status and label.
- Delivery status and label, when available.
- Estimated delivery time, when available.
- A vertical order-status timeline.
- Relevant delivery information.
- Rider name and contact actions when rider information is available.

The timeline should display the events returned by the tracking API.

Do not display a live map, rider location, distance-to-rider indicator, or GPS route unless such capabilities are introduced and supported separately.

Do not invent tracking events or timestamps.

### 8.10 Notifications

The notifications screen should use a clear list-based layout.

Each notification should distinguish between read and unread states.

Use concise titles, supporting descriptions, and timestamps where available.

Push notifications and in-app notifications should follow a consistent visual identity.

### 8.11 Quotation Requests

Quotation requests should use a simple form-oriented layout.

Provide:

- Clear field labels.
- Input guidance.
- Appropriate validation feedback.
- Submission progress indicators.
- Submission confirmation.
- Clear request status information.

Customers should be able to review their submitted quotation requests and their current statuses.

## 9. Interaction and Feedback

All interactive elements should provide appropriate feedback.

Examples include:

- Loading indicators during API operations.
- Disabled states when an action is unavailable.
- Success messages after completed actions.
- Clear validation messages.
- Confirmation before destructive actions.
- Empty states when no data is available.
- Retry actions when appropriate.
- Clear network and service error feedback.

Avoid silent failures.

Do not assume that every unsuccessful API response has the same JSON structure. Error presentation should be based on the response information that is actually available.

## 10. Empty, Loading, and Error States

These states should be designed as part of each feature rather than added as an afterthought.

Examples include:

- Empty cart.
- No products in a category.
- No order history.
- No notifications.
- No quotation requests.
- Missing product image.
- Loading catalogue.
- Loading order details.
- Network unavailable.
- Failed checkout or payment initiation.

Empty states should explain what happened and, where useful, provide a relevant next action.

## 11. Accessibility and Usability

- Maintain sufficient contrast.
- Use readable text sizes.
- Provide accessible labels for icon-only actions.
- Make touch targets comfortable to tap.
- Do not communicate status through colour alone.
- Support text scaling where practical.
- Avoid overly dense layouts.
- Keep important actions easy to locate.
- Provide understandable validation and error messages.

## 12. Responsive Design

The application should be designed mobile-first while supporting different phone sizes and orientations where practical.

Layouts should adapt to available width.

Examples:

- Product grids should adjust their column count when appropriate.
- Cards should not overflow narrow screens.
- Long product names and addresses should wrap safely.
- Important checkout actions should remain accessible.
- Bottom navigation should remain usable on smaller devices.

## 13. Reusable UI Components

As the application develops, identify and reuse common components.

Potential shared components include:

- Primary and secondary buttons.
- Product cards.
- Package cards.
- Price displays.
- Quantity selectors.
- Section headings.
- Search fields.
- Status badges.
- Address cards.
- Cart line items.
- Empty-state displays.
- Loading indicators.
- Error displays.
- Confirmation dialogs.
- Bottom navigation.

Components should be reusable where they genuinely share behaviour or presentation.

Avoid unnecessary abstraction and excessive component fragmentation.

## 14. Implementation Guidance

- Follow the architecture defined in `ARCHITECTURE.md`.
- Keep presentation consistent through a centralized theme.
- Prefer shared components over duplicated UI implementations.
- Keep screen-specific presentation in the relevant feature.
- Separate presentation state from API communication.
- Do not place API requests directly inside UI widgets.
- Do not hardcode server-controlled prices, stock, delivery options, payment availability, or order statuses.
- Preserve the visual direction of the supplied references without copying unsupported functionality.
- Implement screens incrementally.
- Verify layouts and interactions on the Android emulator.
- Check different screen sizes and handle text scaling appropriately.

## 15. Reference Images

The following supplied images are the visual references for the application:

1. **Home screen:** Branding, search, promotional banner, categories, product cards, and bottom navigation.
2. **Product details:** Prominent product photography, pricing, quantity selection, description, and related products.
3. **Cart and checkout:** Cart item cards, address selection, delivery options, payment selection, and order summary.
4. **Order tracking:** Order information, delivery estimate, status timeline, and rider contact presentation.

These references establish the intended visual direction. They are not a requirement to reproduce every displayed element literally.

## 16. Outstanding Design Decisions

The following details can be finalized during implementation:

- Availability of official logo and brand assets.
- Splash screen and onboarding design.
- Final empty-state illustrations.
- Final navigation icons.
- Whether additional brand assets are available for promotional banners.
- Exact spacing and component dimensions where the references do not establish them.

The approved colour palette and Inter typography should remain the foundation of the initial design system unless the project owner explicitly approves a change.

---

**Document Status:** Initial UI and design specification.

**Application:** Fresh Freeze Flutter Mobile Application.

**Design Direction