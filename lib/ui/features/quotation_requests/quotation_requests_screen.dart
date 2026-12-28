import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_text_field.dart';

/// Quotation requests screen (UI-only, mock data).
class QuotationRequestsScreen extends StatelessWidget {
  const QuotationRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: const [
            SizedBox(height: 8),
            Text('Quotation Request', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            SizedBox(height: 16),
            _FormCard(),
            SizedBox(height: 16),
            _SummaryCard(),
            SizedBox(height: 16),
            _ConfirmationCard(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _FormCard extends StatelessWidget {
  const _FormCard();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            AppTextField(label: 'Product'),
            SizedBox(height: 8),
            AppTextField(label: 'Quantity'),
            SizedBox(height: 8),
            AppTextField(label: 'Notes'),
            SizedBox(height: 12),
            AppButton(label: 'Request Quotation', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Summary (mock)'),
            SizedBox(height: 4),
            Text('Product: Frozen Beef'),
            Text('Quantity: 5 kg'),
          ],
        ),
      ),
    );
  }
}

class _ConfirmationCard extends StatelessWidget {
  const _ConfirmationCard();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          'Illustrative confirmation only. No request was submitted.',
          style: AppTypography.supporting,
        ),
      ),
    );
  }
}
