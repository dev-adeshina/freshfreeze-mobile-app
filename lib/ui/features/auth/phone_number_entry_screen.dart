import 'package:freshfreeze/core/theme/app_colors.dart';
import 'package:freshfreeze/core/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import 'view_models/phone_number_entry_view_model.dart';

/// Phone-number entry screen for customer authentication.
///
/// This is a visual, UI-only screen. No real authentication, OTP delivery,
/// or session management is implemented. All data and interactions are mock.
///
/// Form state and validation live in [PhoneNumberEntryViewModel], exposed
/// through Provider. The view remains responsible for presentation only.
class PhoneNumberEntryScreen extends StatefulWidget {
  const PhoneNumberEntryScreen({super.key});

  @override
  State<PhoneNumberEntryScreen> createState() => _PhoneNumberEntryScreenState();
}

class _PhoneNumberEntryScreenState extends State<PhoneNumberEntryScreen> {
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
  }

  void _onPhoneChanged(String value) {
    context.read<PhoneNumberEntryViewModel>().onPhoneChanged(value);
  }

  void _onContinue() {
    // Mock continuation: no real authentication or OTP delivery occurs.
    if (context.read<PhoneNumberEntryViewModel>().validate()) {
      context.push('/otp');
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PhoneNumberEntryViewModel>();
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextField(
                          controller: _phoneController,
                          label: 'Phone number',
                          hint: '801 234 5678',
                          keyboardType: TextInputType.phone,
                          onChanged: _onPhoneChanged,
                        ),
                        if (vm.phoneError != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            vm.phoneError!,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.errorRed,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              AppButton(
                label: 'Continue',
                onPressed: vm.canContinue ? _onContinue : null,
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
