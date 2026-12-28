# IMAGE 04 --- FRESHFREEZE ORDER TRACKING

## Detailed visual deconstruction for design and development

> **Reference:** Fourth supplied FreshFreeze screenshot --- Order
> Tracking page.\
> **Purpose:** A vivid, segment-by-segment visual description for
> recreating the visible interface.\
> **Measurement note:** Dimensions, colours, spacing and font sizes are
> approximate visual estimates from the supplied 576 × 1536 reference
> image.

------------------------------------------------------------------------

## 1. Overall screen composition

The Order Tracking screen is a live-delivery status dashboard. It
combines a compact order summary, a large map with a highlighted rider
route, a vertical delivery-status timeline, a rider contact card and a
photographic proof-of-weighing section.

The page background is a very light cool grey-blue. White cards with
rounded corners and subtle shadows sit on top of it. Royal blue is used
for active tracking, map routes, selected states and the main
call-to-action. Deep navy is used for headings and important values.
Green indicates confirmation or successful progress.

The page reads from top to bottom:

1.  Status bar and tracking header
2.  Order number and estimated delivery summary
3.  Live map and route
4.  Order status timeline
5.  Rider information and contact actions
6.  Live weighing photo proof
7.  Call Rider action
8.  Bottom device home-indicator

------------------------------------------------------------------------

## 2. Segment 01 --- Status bar and tracking header

### Status bar

At the very top, show the native iPhone status bar with `9:41` at the
left and cellular, Wi-Fi and battery indicators at the right. Use
compact dark system icons.

### Header row

The header is centred and sits on the pale blue-white background.

**Back control --- left**

-   A pale-blue circular button, approximately 34--38px diameter.
-   Icon: `ChevronLeft` or `ArrowLeft`.
-   Colour: royal blue.
-   Icon size: approximately 18--20px.
-   Soft, subtle shadow.

**Title --- centre**

Text: `Order Tracking`

-   Approximate size: 17--19px.
-   Weight: 700--800.
-   Colour: deep navy.
-   Centred horizontally.

Subtitle: `FreshFreeze Ibadan`

-   Approximate size: 9--10px.
-   Weight: regular.
-   Colour: muted grey-blue.
-   Centred beneath the title.

**Support control --- right**

A pale-blue circular button matching the back control.

-   Icon: `Headset` or `Headphones`.
-   Colour: royal blue.
-   Size: approximately 18--20px.
-   Button diameter: approximately 34--38px.

The back and support buttons balance the centred title.

------------------------------------------------------------------------

## 3. Segment 02 --- Order number and estimated delivery summary

A wide, pale-blue information card appears directly below the header.

### Card appearance

-   Nearly full content width.
-   Approximate height: 75--85px.
-   Corner radius: 12--14px.
-   Background: pale icy blue, slightly stronger than the page
    background.
-   Border: none or a very subtle cool-blue outline.
-   Shadow: minimal.

### Left side --- order identification

Small label: `Order Number`

-   Size: approximately 10px.
-   Weight: 400.
-   Colour: muted navy-grey.

Order code: `FF-1024`

-   Size: approximately 22--24px.
-   Weight: 800.
-   Colour: deep navy.

Below the code is a small green dot followed by `Live Tracking`.

-   Dot: approximately 6--7px.
-   Colour: green.
-   Text: approximately 9--10px, muted dark green/grey.
-   Align horizontally.

### Right side --- delivery estimate

A small blue clock icon sits inside a pale-blue circular or rounded
background.

-   Icon: `Clock` or `Clock3`.
-   Colour: royal blue.
-   Size: approximately 18--20px.

To its right:

Label: `Estimated Delivery`

-   Size: approximately 9--10px.
-   Colour: muted grey-blue.

Time: `35 mins`

-   Size: approximately 18--20px.
-   Weight: 800.
-   Colour: royal blue.

Supporting line: `Arriving by 2:15 PM`

-   Size: approximately 9px.
-   Colour: muted slate.

The card uses a horizontal two-column composition: order identity on the
left and delivery estimate on the right.

------------------------------------------------------------------------

## 4. Segment 03 --- Live tracking map

The map is the central visual focus of the upper half of the screen. It
appears in a large rounded rectangle directly beneath the order summary.

### Map container

-   Nearly full content width.
-   Approximate height: 190--210px.
-   Corner radius: 13--16px.
-   Clipped contents.
-   Very subtle shadow.

### Map visual treatment

Use a light, low-contrast street map with pale green park areas, soft
grey roads, thin white local streets and muted blue/grey map details. It
should feel like a familiar navigation map but remain visually quiet
enough for the blue delivery route to stand out.

Visible geographic labels include:

-   `University of Ibadan`
-   `Bodija`
-   `Oyo Road`
-   `Challenge`
-   `Dugbe`

These labels are small and muted, with green or grey accents where
appropriate. Use a realistic map tile or a carefully recreated map
illustration rather than a blank grid.

### Delivery route

A thick royal-blue route line runs diagonally across the map, connecting
the rider's current position and the delivery destination.

-   Stroke: approximately 4--5px.
-   Colour: vivid royal blue.
-   Rounded line caps and joins.
-   White outline or subtle halo may be used to separate it from the
    map.

Small circular blue/white nodes appear along the route to indicate route
points.

### Rider location marker

Near the upper-middle/left portion of the route is a circular rider
marker.

-   Outer ring: white with a soft shadow.
-   Inner circle: rider/motorcycle photograph or small rider
    illustration.
-   Approximate diameter: 48--56px.
-   A blue route line connects to it.

### Destination marker

Near the lower-right portion of the route is a dark navy map pin with a
white house symbol.

-   Pin icon: `MapPin` or custom map marker.
-   House symbol: `House`.
-   Label beside it: `Home`.
-   Marker should be prominent and anchored precisely to the route
    endpoint.

### Store/location marker

A smaller blue snowflake pin identifies `FreshFreeze, Bodija`.

-   Icon: `Snowflake` inside a blue map marker.
-   Label: `FreshFreeze, Bodija`.
-   Text: small, dark navy, approximately 10px.

### Rider distance capsule

At the upper-right area of the map is a small white rounded capsule
reading `Rider is 2.4 km away`.

-   Font size: approximately 9--10px.
-   Weight: 600.
-   Colour: dark navy.
-   A small blue navigation arrow icon (`Navigation` or `Navigation2`)
    appears at the right.
-   Soft shadow, 7--9px radius.

### Map controls

At the lower-left is a white circular location/recenter control.

-   Icon: `Crosshair` or `LocateFixed`.
-   Colour: blue-grey.
-   Diameter: approximately 34px.

At the lower-right is a white rounded rectangle reading `Full Map`,
preceded by an expand icon.

-   Icon: `Expand` or `Maximize`.
-   Text: approximately 10px, semibold.
-   Background: white.
-   Corner radius: 8--10px.
-   Soft shadow.

------------------------------------------------------------------------

## 5. Segment 04 --- Order Status timeline

Below the map is a large white card with rounded corners and a subtle
shadow.

### Section heading

Left: `Order Status`

-   Size: approximately 14px.
-   Weight: 700.
-   Colour: deep navy.

Right: `View Details` followed by `ChevronRight`.

-   Size: approximately 10--11px.
-   Weight: 600.
-   Colour: royal blue.

### Vertical timeline structure

Four status steps are arranged vertically. A vertical line connects the
circular status indicators on the left. Text content sits to the right,
and small supporting icons or status indicators align near the far-right
edge.

#### Step 1 --- Order Confirmed

-   Status circle: solid royal blue.
-   Inner icon: white `Check`.
-   Title: `Order Confirmed`.
-   Title style: approximately 11--12px, bold navy.
-   Supporting line: `10:42 AM • 5 items`.
-   Supporting style: approximately 9px, muted grey-blue.
-   Right-side icon: `ClipboardList` or `FileText`, blue.

This step is complete.

#### Step 2 --- Packed in Cooler Box

-   Status circle: solid royal blue.
-   Inner icon: white `Check`.
-   Title: `Packed in Cooler Box`.
-   Supporting line: `11:05 AM • Sealed & Chilled`.
-   Right-side icon: `Package` or `Box`, blue.

This step is complete.

#### Step 3 --- Rider on the Way

This is the active tracking stage.

-   Status circle: solid royal blue.
-   Inner icon: white `Check`.
-   Title: `Rider on the Way`.
-   Supporting line: `11:18 AM • Currently on Oyo Road`.
-   Small motorcycle icon: `Bike` or `Motorbike` equivalent.
-   A small pale-blue capsule reads `In Progress`, with a tiny
    gear/route-style icon if matching the reference.

The active row may have a pale-blue tinted background or a slightly
stronger emphasis than the completed rows.

#### Step 4 --- Delivered

This step is pending.

-   Status circle: white fill with grey-blue outline.
-   No check mark; use an empty circle.
-   Title: `Delivered`, muted grey-blue.
-   Supporting line: `Estimated by 2:15 PM`.
-   Right-side icon: `Package` or `Box`, pale grey-blue.

The vertical connecting line is blue for completed/active progress and
muted grey for the pending portion. Keep each step evenly spaced and
aligned.

------------------------------------------------------------------------

## 6. Segment 05 --- Rider information and contact actions

A separate white rider card appears beneath the status timeline.

### Card appearance

-   Full content width.
-   Approximate height: 68--76px.
-   Corner radius: 12--14px.
-   White background.
-   Soft, diffuse grey shadow.
-   Internal horizontal alignment.

### Rider avatar

On the left is a circular photograph of the delivery rider.

-   Approximate diameter: 42--46px.
-   Image clipped to a perfect circle.
-   A small green online indicator overlaps the lower-right edge.
-   Thin white border around the avatar.

### Rider details

Name: `Emeka O.`

-   Approximate size: 12--13px.
-   Weight: 700.
-   Colour: deep navy.

A small blue verified badge/check appears after the name.

Second line: `Rider • Honda Motorcycle`

-   Size: approximately 9--10px.
-   Colour: muted grey-blue.

Third line: a small gold star followed by `4.8` and `(120 deliveries)`.

-   Star: `Star`, gold/yellow, approximately 10px.
-   Rating: bold navy, approximately 10px.
-   Delivery count: muted grey-blue, approximately 9px.

### Contact controls

On the right are two circular action controls with labels beneath them.

**Call**

-   Circular white/pale-blue button, approximately 38--40px.
-   Icon: `Phone`, blue.
-   Label: `Call`, approximately 9px, dark navy.

**Chat**

-   Circular white/pale-blue button, approximately 38--40px.
-   Icon: `MessageCircle` or `MessagesSquare`, blue.
-   Label: `Chat`, approximately 9px, dark navy.

The two actions are evenly spaced and aligned vertically.

------------------------------------------------------------------------

## 7. Segment 06 --- Live Weighing Photo Proof

This section sits below the rider card and provides visual evidence of
the packed order.

### Section heading row

Left: `Live Weighing Photo Proof`

-   Size: approximately 13--14px.
-   Weight: 700.
-   Colour: deep navy.

Right: a compact blue pill reading `Verified`, with a small white check
icon.

-   Background: royal blue.
-   Text: white, approximately 9px, semibold.
-   Icon: `CheckCircle` or `Check`.
-   Corner radius: pill-shaped.

### Supporting text

`Photos taken before dispatch • 11:04 AM`

-   Size: approximately 9--10px.
-   Colour: muted grey-blue.
-   Positioned directly beneath the heading row.

### Three photographic proof tiles

Three image tiles are arranged horizontally in one row with small gaps.
Each tile is a rounded rectangle, approximately equal width and height.

**Tile 1 --- Scale reading**

The photograph shows a digital weighing scale with a visible numerical
reading, approximately `2.50`, and a bag/package of frozen food on the
platform.

-   Image should be photographic.
-   Small timestamp overlay near the bottom: `11:03 AM`.
-   Blue circular verification check near the upper-right.

**Tile 2 --- Packed cooler box**

The photograph shows frozen products arranged inside a blue insulated
cooler box. The contents are visible from above.

-   Timestamp overlay: `11:04 AM`.
-   Blue verification check in the upper-right.

**Tile 3 --- Sealed FreshFreeze package**

The photograph shows a white or pale-blue FreshFreeze-branded sealed
cooler/package viewed from above.

-   Brand mark visible on the lid.
-   Timestamp overlay: `11:04 AM`.
-   Blue verification check in the upper-right.

Each image uses a consistent crop and rounded corners of approximately
8--10px. The timestamp is small white text on a translucent dark overlay
near the bottom edge. The check badge is a blue circle with a white
check.

### Verified product-weight row

Below the three photographs is a compact horizontal row of three
verified item summaries:

-   `Chicken 1kg • 2.50kg`
-   `Turkey 1kg`
-   `Catfish 1kg`

Each item begins with a small snowflake/frozen icon or pale-blue
circular symbol. A small blue check badge appears after the item text.

Text is approximately 9--10px, muted navy, with blue verification
accents. Keep the row compact and evenly spaced.

------------------------------------------------------------------------

## 8. Segment 07 --- Call Rider primary action

A wide royal-blue button appears near the bottom of the screen.

-   Width: almost the full inner content width.
-   Height: approximately 38--42px.
-   Corner radius: 11--13px.
-   Background: vivid royal blue.
-   Icon: `Phone`, white, approximately 16--18px.
-   Text: `Call Rider`, white, bold, approximately 13--14px.
-   Icon and label are centred together as one horizontal group.

The button is visually strong and easy to tap. It is distinct from the
smaller Call and Chat controls in the rider card.

------------------------------------------------------------------------

## 9. Segment 08 --- Bottom device area

The screen does not show a five-item app navigation bar. The bottom area
is minimal and ends with the black iPhone home-indicator centred
horizontally.

The indicator is approximately 100--110px wide and 4--5px high, with
fully rounded ends.

------------------------------------------------------------------------

## 10. Global visual language

### Approximate colour palette

  Role                 Approximate colour
  -------------------- --------------------
  Primary royal blue   `#087DE5`
  Deep navy            `#102D59`
  Pale icy blue        `#EAF4FF`
  Page background      `#F4F8FD`
  White cards          `#FFFFFF`
  Secondary text       `#8291A4`
  Success green        `#20B66A`
  Rating gold          `#F4C542`
  Pending grey         `#AAB7C6`
  Map route blue       `#1683EA`
  Map park green       `#DCEEDC`

### Typography

Inter or a similar clean sans-serif family is suitable.

  Element               Approx. size Weight
  ------------------- -------------- ----------
  Page title                17--19px 700--800
  Order number              22--24px 800
  Delivery estimate         18--20px 800
  Section headings          13--14px 700
  Timeline titles           11--12px 700
  Rider name                12--13px 700
  Supporting text            9--10px 400
  Primary button            13--14px 700

### Icon equivalents

Use a consistent outline icon family, generally 1.8--2px stroke:

`ChevronLeft`, `Headset`, `Clock`, `Navigation`, `MapPin`, `House`,
`Crosshair`, `LocateFixed`, `Expand`, `Maximize`, `Check`,
`CheckCircle`, `ClipboardList`, `FileText`, `Package`, `Box`, `Bike`,
`Star`, `Phone`, `MessageCircle`, `MessagesSquare`, `Snowflake`.

Some map markers, rider avatars and verification overlays may need
custom artwork or image assets rather than stock icons.

### Shapes, borders and shadows

-   Summary card: 12--14px radius.
-   Map container: 13--16px radius, clipped.
-   Timeline card: 12--14px radius.
-   Rider card: 12--14px radius.
-   Proof thumbnails: 8--10px radius.
-   Status badges: pill-shaped.
-   Circular controls: 50% radius.
-   Main Call Rider button: 11--13px radius.
-   Cards: white surfaces with soft, low-opacity shadows.
-   Map: no heavy shadow; rely on its rounded container edge.

### Spacing and alignment

Use approximately 12--15px horizontal page margins. Maintain 10--14px
gaps between major cards. Keep the map nearly full width and visually
dominant. The timeline should use a stable left icon rail, with all
titles and descriptions aligned to a common text column. The rider card
should balance avatar/details on the left with call/chat controls on the
right. The proof photos should be equal width and height.

------------------------------------------------------------------------

## 11. Recreation priorities

1.  Reproduce the pale-blue order summary card with order number and
    delivery estimate side by side.
2.  Make the map visually convincing, with a clear blue route, rider
    marker, store marker, home destination and supporting labels.
3.  Use a four-step vertical timeline with three completed/active states
    and one pending state.
4.  Preserve the rider profile card, online indicator, verified badge,
    rating and contact actions.
5.  Treat the three weighing-proof photographs as important evidence,
    not decorative thumbnails.
6.  Keep the Verified badge and item-weight confirmations visible.
7.  Make the Call Rider button prominent at the bottom.
8.  Use soft white cards, cool backgrounds and consistent blue/green
    status colours.
9.  Treat all measurements as visual estimates and refine against the
    supplied screenshot.

------------------------------------------------------------------------

**End of Image 04 --- Order Tracking visual deconstruction.**