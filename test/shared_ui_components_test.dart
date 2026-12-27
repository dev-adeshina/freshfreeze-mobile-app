import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/core/widgets/app_badge.dart';
import 'package:freshfreeze/ui/core/widgets/app_button.dart';
import 'package:freshfreeze/ui/core/widgets/app_card.dart';
import 'package:freshfreeze/ui/core/widgets/section_header.dart';

void main() {
  testWidgets('AppButton renders label and responds to tap', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: AppButton(
            label: 'Add to cart',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Add to cart'), findsOneWidget);
    await tester.tap(find.text('Add to cart'));
    expect(tapped, isTrue);
  });

  testWidgets('AppButton shows loading indicator when loading', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: AppButton(
            label: 'Submit',
            onPressed: null,
            isLoading: true,
          ),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('AppCard renders child content', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: AppCard(
            child: Text('Card content'),
          ),
        ),
      ),
    );

    expect(find.text('Card content'), findsOneWidget);
  });

  testWidgets('AppBadge renders all variants', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: Column(
            children: [
              AppBadge(label: 'In stock', variant: AppBadgeVariant.success),
              AppBadge(label: 'Pending', variant: AppBadgeVariant.warning),
              AppBadge(label: 'Failed', variant: AppBadgeVariant.error),
              AppBadge(label: 'Info', variant: AppBadgeVariant.info),
            ],
          ),
        ),
      ),
    );

    expect(find.text('In stock'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
    expect(find.text('Info'), findsOneWidget);
  });

  testWidgets('SectionHeader renders title', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: SectionHeader(title: 'Popular products'),
        ),
      ),
    );

    expect(find.text('Popular products'), findsOneWidget);
  });
}
