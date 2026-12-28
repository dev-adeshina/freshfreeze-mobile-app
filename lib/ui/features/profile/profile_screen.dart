import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/section_header.dart';

/// Profile and address management screen for the Fresh Freeze customer
/// application.
///
/// This is a visual, UI-only screen. All content uses clearly identified
/// mock data. No real API integration, business behaviour, profile
/// persistence, address CRUD, default-address changes or backend
/// communication is introduced in Unit 001.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: const [
            SizedBox(height: 8),
            _ProfileHeader(),
            SizedBox(height: 16),
            _ProfileSummaryCard(),
            SizedBox(height: 16),
            _ProfileFieldsSection(),
            SizedBox(height: 16),
            _SavedAddressesSection(),
            SizedBox(height: 16),
            _AddressFormExample(),
            SizedBox(height: 16),
            _EmptyAddressStateExample(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mock data (UI-only, clearly identified as sample content)
// ---------------------------------------------------------------------------

class ProfileMock {
  const ProfileMock({
    required this.name,
    required this.email,
    required this.phone,
    required this.phoneVerified,
  });

  final String name;
  final String email;
  final String phone;
  final bool phoneVerified;
}

class AddressMock {
  const AddressMock({
    required this.label,
    required this.street,
    required this.city,
    required this.state,
    required this.deliveryZone,
    required this.landmark,
    required this.notes,
    required this.isDefault,
  });

  final String label;
  final String street;
  final String city;
  final String state;
  final String deliveryZone;
  final String landmark;
  final String notes;
  final bool isDefault;
}

const _profile = ProfileMock(
  name: 'Adeshina Customer',
  email: 'customer@example.com',
  phone: '+234 800 000 0000',
  phoneVerified: true,
);

const _addresses = <AddressMock>[
  AddressMock(
    label: 'Home',
    street: '12, Adeola Odeku Avenue, Bodija',
    city: 'Ibadan',
    state: 'Oyo State',
    deliveryZone: 'Bodija Zone',
    landmark: 'Near Bodija Market',
    notes: 'Ring bell at gate',
    isDefault: true,
  ),
  AddressMock(
    label: 'Office',
    street: '45, Ring Road, Ibadan',
    city: 'Ibadan',
    state: 'Oyo State',
    deliveryZone: 'Ring Road Zone',
    landmark: 'Opposite Shoprite',
    notes: 'Leave at reception',
    isDefault: false,
  ),
];

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {},
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondaryText.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.chevron_left,
              color: AppColors.navy,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            children: [
              Text(
                'My Profile',
                style: AppTypography.sectionTitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.ac_unit,
                    color: AppColors.primaryBlue,
                    size: 11,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'FreshFreeze Ibadan',
                    style: AppTypography.supporting.copyWith(
                      fontSize: 10,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: () {},
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondaryText.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.settings_outlined,
              color: AppColors.navy,
              size: 18,
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Profile summary card
// ---------------------------------------------------------------------------

class _ProfileSummaryCard extends StatelessWidget {
  const _ProfileSummaryCard();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.iceBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.primaryBlue,
              size: 32,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _profile.name,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _profile.email,
                  style: AppTypography.supporting.copyWith(fontSize: 11),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    if (_profile.phoneVerified)
                      AppBadge(
                        label: 'Phone Verified',
                        variant: AppBadgeVariant.success,
                      )
                    else
                      AppBadge(
                        label: 'Phone Unverified',
                        variant: AppBadgeVariant.warning,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Profile fields section (editable-looking, non-operational)
// ---------------------------------------------------------------------------

class _ProfileFieldsSection extends StatelessWidget {
  const _ProfileFieldsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Profile Information',
          trailing: Text(
            'Edit',
            style: AppTypography.supporting.copyWith(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _ProfileFieldRow(
                label: 'Full Name',
                value: _profile.name,
                icon: Icons.person_outline,
              ),
              const Divider(height: 1, color: AppColors.border),
              _ProfileFieldRow(
                label: 'Email Address',
                value: _profile.email,
                icon: Icons.email_outlined,
              ),
              const Divider(height: 1, color: AppColors.border),
              _ProfileFieldRow(
                label: 'Phone Number',
                value: _profile.phone,
                icon: Icons.phone_outlined,
                trailing: _profile.phoneVerified
                    ? AppBadge(
                        label: 'Verified',
                        variant: AppBadgeVariant.success,
                      )
                    : AppBadge(
                        label: 'Unverified',
                        variant: AppBadgeVariant.warning,
                      ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Mock profile data — for visual presentation only.',
          style: AppTypography.supporting.copyWith(
            fontSize: 9,
            color: AppColors.secondaryText,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}

class _ProfileFieldRow extends StatelessWidget {
  const _ProfileFieldRow({
    required this.label,
    required this.value,
    required this.icon,
    this.trailing,
  });

  final String label;
  final String value;
  final IconData icon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryBlue, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.supporting.copyWith(
                    fontSize: 10,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.navy,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 8),
            trailing!,
          ],
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right,
            color: AppColors.secondaryText,
            size: 16,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Saved addresses section
// ---------------------------------------------------------------------------

class _SavedAddressesSection extends StatelessWidget {
  const _SavedAddressesSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Saved Addresses',
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add, color: AppColors.white, size: 14),
                SizedBox(width: 4),
                Text(
                  'Add',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _addresses.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _AddressCard(address: _addresses[index]),
            );
          },
        ),
      ],
    );
  }
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({required this.address});

  final AddressMock address;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.iceBlue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: AppColors.primaryBlue,
                      size: 12,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      address.label,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (address.isDefault)
                AppBadge(
                  label: 'Default',
                  variant: AppBadgeVariant.success,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            address.street,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${address.city}, ${address.state}',
            style: AppTypography.supporting.copyWith(fontSize: 11),
          ),
          const SizedBox(height: 8),
          _AddressDetailRow(label: 'Delivery Zone', value: address.deliveryZone),
          _AddressDetailRow(label: 'Landmark', value: address.landmark),
          _AddressDetailRow(label: 'Notes', value: address.notes),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: null,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Edit',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: null,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Delete',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: null,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Set Default',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AddressDetailRow extends StatelessWidget {
  const _AddressDetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: AppTypography.supporting.copyWith(
                fontSize: 10,
                color: AppColors.secondaryText,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: AppColors.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Address detail / form presentation (editable-looking, non-operational)
// ---------------------------------------------------------------------------

class _AddressFormExample extends StatelessWidget {
  const _AddressFormExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Address Form (visual only)',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 12),
          _FormField(label: 'Address Label', placeholder: 'e.g. Home'),
          const SizedBox(height: 8),
          _FormField(label: 'Street', placeholder: 'Street address'),
          const SizedBox(height: 8),
          _FormField(label: 'City', placeholder: 'City'),
          const SizedBox(height: 8),
          _FormField(label: 'State', placeholder: 'State'),
          const SizedBox(height: 8),
          _FormField(label: 'Delivery Zone', placeholder: 'Zone'),
          const SizedBox(height: 8),
          _FormField(label: 'Landmark', placeholder: 'Nearby landmark'),
          const SizedBox(height: 8),
          _FormField(label: 'Additional Notes', placeholder: 'Delivery notes'),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: 'Save Address',
              onPressed: null,
            ),
          ),
        ],
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({required this.label, required this.placeholder});

  final String label;
  final String placeholder;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.supporting.copyWith(
            fontSize: 10,
            color: AppColors.secondaryText,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.border),
          ),
          child: Text(
            placeholder,
            style: AppTypography.supporting.copyWith(
              fontSize: 12,
              color: AppColors.secondaryText,
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Empty address state example
// ---------------------------------------------------------------------------

class _EmptyAddressStateExample extends StatelessWidget {
  const _EmptyAddressStateExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          const Icon(
            Icons.location_off_outlined,
            color: AppColors.secondaryText,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'No saved addresses',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Add a delivery address to speed up checkout.',
                  style: AppTypography.supporting.copyWith(fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
