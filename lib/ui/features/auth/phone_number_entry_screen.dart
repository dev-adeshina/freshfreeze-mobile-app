import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import 'otp_verification_screen.dart';

/// Phone-number entry screen for customer authentication.
///
/// This is a visual, UI-only screen. No real authentication, OTP delivery,
/// or session management is implemented. All data and interactions are mock.
class PhoneNumberEntryScreen extends StatefulWidget {
  const PhoneNumberEntryScreen({super.key});

  @override
  State<PhoneNumberEntryScreen> createState() => _PhoneNumberEntryScreenState();
}

class _PhoneNumberEntryScreenState extends State<PhoneNumberEntryScreen> {
  final _phoneController = TextEditingController();
  bool _hasPhone = false;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_onPhoneChanged);
  }

  void _onPhoneChanged() {
    final hasPhone = _phoneController.text.trim().isNotEmpty;
    if (hasPhone != _hasPhone) {
      setState(() => _hasPhone = hasPhone);
    }
  }

  @override
  void dispose() {
    _phoneController.removeListener(_onPhoneChanged);
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign In'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter your phone number',
                style: AppTypography.mainTitle,
              ),
              const SizedBox(height: 8),
              Text(
                'We will send a verification code to your phone number.',
                style: AppTypography.supporting,
              ),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 80,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Text(
                      '+234',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppTextField(
                      controller: _phoneController,
                      label: 'Phone number',
                      hint: '801 234 5678',
                      keyboardType: TextInputType.phone,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              AppButton(
                label: 'Continue',
                // TEMPORARY DEVELOPMENT PREVIEW: navigates to OTP screen.
                // Remove when proper navigation is implemented in Unit 002/003.
                onPressed: _hasPhone
                    ? () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const OtpVerificationScreen(),
                          ),
                        );
                      }
                    : null,
              ),
              const SizedBox(height: 16),
              Text(
                'Sample phone number shown for visual preview only.',
                style: AppTypography.supporting,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
