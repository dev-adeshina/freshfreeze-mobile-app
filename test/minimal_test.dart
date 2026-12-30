import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:freshfreeze/ui/core/widgets/section_header.dart';
import 'package:freshfreeze/ui/features/home/view_models/home_browsing_view_model.dart';
import 'package:freshfreeze/core/theme/app_theme.dart';

void main() {
  testWidgets('test horizontal ListView.builder before SectionHeaders', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.lightTheme,
      home: ChangeNotifierProvider(
        create: (_) => HomeBrowsingViewModel(),
        child: Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                SectionHeader(title: 'A'),
                SizedBox(
                  height: 68,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Container(
                          width: 72,
                          color: Colors.blue,
                          child: const Text('Cat'),
                        ),
                      );
                    },
                  ),
                ),
                SectionHeader(title: 'B'),
                const Text('z'),
                SectionHeader(title: 'C'),
                const Text('w'),
              ],
            ),
          ),
        ),
      ),
    ));

    final headers = find.byType(SectionHeader);
    debugPrint('Found ${headers.evaluate().length} SectionHeaders');
    expect(headers, findsNWidgets(3));
  });
}
