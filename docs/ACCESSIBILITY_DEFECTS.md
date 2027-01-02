# Accessibility / Responsive Defects (known)

Reproduced via `flutter test test/accessibility_responsive_test.dart`.

1. Cart screen horizontal overflow at 390x844 (1px+), at compact width.
2. Quotation screen overflow at 200% text scaling (280px+ at tested size).
3. Notification screen overflow at some compact sizes (52px+).

These were found during 004.006 validation. Fixing them is UI work outside this
testing assignment; they are tracked for a follow-up. Tests are regression captures
and assert the defect is present, not that the UI is acceptable.
