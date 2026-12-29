import 'package:freshfreeze/core/theme/app_colors.dart';
import 'package:freshfreeze/core/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import 'view_models/otp_verification_view_model.dart';

/// OTP verification screen for customer authentication.
///
/// This is a visual, UI-only screen. No real OTP verification, delivery,
/// or session management is implemented. All data and interactions are mock.
///
/// Form state, validation, and the temporary local resend countdown live in
/// [OtpVerificationViewModel], exposed through Provider. The view remains
/// responsible for presentation only.
class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const int _otpLength = 6;

  final List<TextEditingController> _controllers =
      List.generate(_otpLength, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(_otpLength, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
  }

  void _onOtpChanged(int index, String value) {
    context.read<OtpVerificationViewModel>().onOtpChanged(index, value);
    if (value.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _onVerify() {
    // Mock verification: no real OTP verification or authentication occurs.
    if (context.read<OtpVerificationViewModel>().onVerify()) {
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) {
          context.go('/shell');
        }
      });
    }
  }

  void _onResend() {
    context.read<OtpVerificationViewModel>().onResend();
  }

  @override
  void dispose() {
    for (int i = 0; i < _otpLength; i++) {
      _controllers[i].dispose();
      _focusNodes[i].dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OtpVerificationViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify Code'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter verification code',
                style: AppTypography.mainTitle,
              ),
              const SizedBox(height: 8),
              Text(
                'We sent a 6-digit code to your phone number.',
                style: AppTypography.supporting,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_otpLength, (index) {
                  return SizedBox(
                    width: 44,
                    height: 52,
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                        counterText: '',
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onChanged: (value) => _onOtpChanged(index, value),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),
              if (vm.otpError != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    vm.otpError!,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.errorRed,
                    ),
                  ),
                ),
              if (vm.showInvalidFeedback && vm.otpError == null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    'Invalid code. Please try again. (Sample feedback)',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.errorRed,
                    ),
                  ),
                ),
              if (vm.showSuccess)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      AppBadge(
                        label: 'Verified',
                        variant: AppBadgeVariant.success,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Verification successful. (Sample presentation)',
                        style: AppTypography.supporting,
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              AppButton(
                label: 'Verify',
                onPressed: vm.isOtpComplete ? _onVerify : null,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!vm.showResend) ...[
                    Text(
                      'Resend code in ${vm.formattedTime}',
                      style: AppTypography.supporting,
                    ),
                  ] else ...[
                    TextButton(
                      onPressed: _onResend,
                      child: Text(
                        'Resend Code',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Sample countdown and verification for visual preview only.',
                style: AppTypography.supporting,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
