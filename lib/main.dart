import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'ui/features/auth/phone_number_entry_screen.dart';

void main() {
  runApp(const FreshFreezeApp());
}

/// Root application widget for Fresh Freeze.
class FreshFreezeApp extends StatelessWidget {
  const FreshFreezeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fresh Freeze',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // TEMPORARY DEVELOPMENT PREVIEW: launches into auth flow.
      // Remove when proper navigation is implemented in Unit 002/003.
      home: const PhoneNumberEntryScreen(),
    );
  }
}