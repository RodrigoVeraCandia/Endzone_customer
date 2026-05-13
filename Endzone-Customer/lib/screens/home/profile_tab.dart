import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../data/mock_data.dart';
import '../../models/customer.dart';
import '../../shared/widgets/atoms/primary_button.dart';
import '../auth/login_screen.dart';
import '../profile/edit_profile_screen.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  late Customer _customer;
  String? _profileImagePath;

  @override
  void initState() {
    super.initState();
    _customer = mockCustomer;
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 85);
    if (picked != null) setState(() => _profileImagePath = picked.path);
  }

  void _showImageSourceSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.s2),
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppSpacing.s4),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from gallery'),
              onTap: () { Navigator.pop(context); _pickImage(ImageSource.gallery); },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Take a photo'),
              onTap: () { Navigator.pop(context); _pickImage(ImageSource.camera); },
            ),
            if (_profileImagePath != null)
              ListTile(
                leading: const Icon(Icons.delete_outline, color: AppColors.red),
                title: const Text('Remove photo', style: TextStyle(color: AppColors.red)),
                onTap: () { Navigator.pop(context); setState(() => _profileImagePath = null); },
              ),
            const SizedBox(height: AppSpacing.s4),
          ],
        ),
      ),
    );
  }

  Future<void> _openEdit() async {
    final updated = await Navigator.of(context).push<Customer>(
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(customer: _customer),
      ),
    );
    if (updated != null) setState(() => _customer = updated);
  }

  @override
  Widget build(BuildContext context) {
    final customer = _customer;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.s4),
          Center(
            child: _Avatar(
              initials: customer.initials,
              imagePath: _profileImagePath,
              onTap: _showImageSourceSheet,
            ),
          ),
          const SizedBox(height: AppSpacing.s3),
          Center(child: Text(customer.fullName, style: AppTextStyles.headlineMedium)),
          Center(
            child: Text(
              customer.email,
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.greyDesc),
            ),
          ),
          const SizedBox(height: AppSpacing.s6),
          _InfoCard(
            title: 'Contact Information',
            rows: [
              _InfoRow(icon: Icons.phone_outlined, label: 'Phone', value: customer.phone),
              _InfoRow(icon: Icons.email_outlined, label: 'Email', value: customer.email),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          _InfoCard(
            title: 'Delivery Address',
            rows: [
              _InfoRow(icon: Icons.location_on_outlined, label: 'Address Line 1', value: customer.address1),
              if (customer.address2.isNotEmpty)
                _InfoRow(icon: Icons.more_horiz, label: 'Address Line 2', value: customer.address2),
              _InfoRow(icon: Icons.location_city_outlined, label: 'City', value: customer.city),
              _InfoRow(icon: Icons.map_outlined, label: 'State', value: customer.state),
              _InfoRow(icon: Icons.markunread_mailbox_outlined, label: 'Zipcode', value: customer.zipcode),
            ],
          ),
          const SizedBox(height: AppSpacing.s6),
          PrimaryButton(
            label: 'Edit Profile',
            variant: ButtonVariant.outlined,
            onPressed: _openEdit,
          ),
          const SizedBox(height: AppSpacing.s3),
          PrimaryButton(
            label: 'Sign Out',
            variant: ButtonVariant.danger,
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (_) => false,
              );
            },
          ),
          const SizedBox(height: AppSpacing.s6),
          Center(
            child: Text(
              '© Novacrest Systems — All rights reserved',
              style: AppTextStyles.labelSmall.copyWith(color: AppColors.greyLight),
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String initials;
  final String? imagePath;
  final VoidCallback onTap;

  const _Avatar({
    required this.initials,
    required this.onTap,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: imagePath == null ? AppColors.gradientBrandHorizontal : null,
              color: imagePath != null ? AppColors.outlineVariant : null,
              image: imagePath != null
                  ? DecorationImage(
                      image: FileImage(File(imagePath!)),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: imagePath == null
                ? Center(
                    child: Text(
                      initials,
                      style: AppTextStyles.headlineLarge.copyWith(color: AppColors.white),
                    ),
                  )
                : null,
          ),
          // Camera badge
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 2),
            ),
            child: const Icon(Icons.camera_alt, size: 14, color: AppColors.white),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<Widget> rows;

  const _InfoCard({required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
        boxShadow: const [
          BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s2,
            ),
            child: Text(title, style: AppTextStyles.titleMedium),
          ),
          const Divider(height: 1, color: AppColors.outlineVariant),
          ...rows,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s4,
        vertical: AppSpacing.s3,
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.greyDesc),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.labelSmall.copyWith(color: AppColors.greyLabel)),
                const SizedBox(height: 2),
                Text(value, style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
