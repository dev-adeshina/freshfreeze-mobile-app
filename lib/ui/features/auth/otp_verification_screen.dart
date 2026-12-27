import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_shell.dart';

/// OTP verification screen for customer authentication.
///
/// This is a visual, UI-only screen. No real OTP verification, delivery,
/// or session management is implemented. All data and interactions are mock.
class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const int _otpLength = 6;
  static const int _countdownSeconds = 120;

  final List<TextEditingController> _controllers =
      List.generate(_otpLength, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(_otpLength, (_) => FocusNode());

  int _remainingSeconds = _countdownSeconds;
  Timer? _timer;
  bool _showResend = false;
  bool _showInvalidFeedback = false;
  bool _showSuccess = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
    for (int i = 0; i < _otpLength; i++) {
      _controllers[i].addListener(_onOtpChanged);
    }
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() {
      _remainingSeconds = _countdownSeconds;
      _showResend = false;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        timer.cancel();
        setState(() => _showResend = true);
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  void _onOtpChanged() {
    setState(() {});
  }

  bool get _isOtpComplete {
    return _controllers.every((c) => c.text.trim().isNotEmpty);
  }

  String get _otpValue {
    return _controllers.map((c) => c.text.trim()).join();
  }

  void _onVerify() {
    // Mock verification: "000000" simulates an invalid OTP.
    if (_otpValue == '000000') {
      setState(() {
        _showInvalidFeedback = true;
        _showSuccess = false;
      });
    } else {
      setState(() {
        _showInvalidFeedback = false;
        _showSuccess = true;
      });
      // TEMPORARY DEVELOPMENT PREVIEW: navigates to dashboard on success.
      // Remove when proper navigation is implemented in Unit 002/003.
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => const AppShell(),
            ),
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (int i = 0; i < _otpLength; i++) {
      _controllers[i].removeListener(_onOtpChanged);
      _controllers[i].dispose();
      _focusNodes[i].dispose();
    }
    super.dispose();
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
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
                      onChanged: (value) {
                        if (value.isNotEmpty && index < _otpLength - 1) {
                          _focusNodes[index + 1].requestFocus();
                        }
                        if (value.isEmpty && index > 0) {
                          _focusNodes[index - 1].requestFocus();
                        }
                      },
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),
              if (_showInvalidFeedback)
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
              if (_showSuccess)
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
                onPressed: _isOtpComplete ? _onVerify : null,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!_showResend) ...[
                    Text(
                      'Resend code in ${_formatTime(_remainingSeconds)}',
                      style: AppTypography.supporting,
                    ),
                  ] else ...[
                    TextButton(
                      onPressed: _startCountdown,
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
