import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../data/mock_data.dart';
import '../../models/package.dart';
import '../../shared/widgets/atoms/package_card.dart';
import '../package/package_detail_screen.dart';

class InPudoTab extends StatefulWidget {
  const InPudoTab({super.key});

  @override
  State<InPudoTab> createState() => _InPudoTabState();
}

class _InPudoTabState extends State<InPudoTab> {
  late List<Package> _packages;

  @override
  void initState() {
    super.initState();
    _packages = List.from(mockActivePackages);
  }

  void _requestReturn(Package package) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
        ),
        title: Text('Request Return', style: AppTextStyles.titleMedium),
        content: Text(
          'Are you sure you want to request a return for package ${package.trackingId}?',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: AppTextStyles.labelLarge.copyWith(color: AppColors.greyDesc)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() {
                final idx = _packages.indexWhere((p) => p.id == package.id);
                if (idx != -1) {
                  _packages[idx] = Package(
                    id: package.id,
                    customerId: package.customerId,
                    trackingId: package.trackingId,
                    status: PackageStatus.returnRequested,
                    arrivalDate: package.arrivalDate,
                    expiryDate: package.expiryDate,
                  );
                }
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Return successfully requested'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Text('Yes, request',
                style: AppTextStyles.labelLarge.copyWith(color: AppColors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final expiring = _packages.where((p) => p.isExpiringSoon).length;

    return RefreshIndicator(
      onRefresh: () async => await Future.delayed(const Duration(seconds: 1)),
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.defaultPadding),
        children: [
          if (expiring > 0) _ExpiryBanner(count: expiring),
          if (expiring > 0) const SizedBox(height: AppSpacing.s4),
          _SummaryRow(count: _packages.length),
          const SizedBox(height: AppSpacing.s4),
          ..._packages.map(
            (p) => PackageCard(
              package: p,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => PackageDetailScreen(package: p)),
              ),
            ),
          ),
          if (_packages.isEmpty)
            const _EmptyState(
              icon: Icons.inventory_2_outlined,
              message: 'You have no active packages at this time',
            ),
        ],
      ),
    );
  }
}

class _ExpiryBanner extends StatelessWidget {
  final int count;

  const _ExpiryBanner({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s3),
      decoration: BoxDecoration(
        color: AppColors.orange.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: AppColors.orange.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: AppColors.orange, size: 20),
          const SizedBox(width: AppSpacing.s2),
          Expanded(
            child: Text(
              '$count package${count != 1 ? 's' : ''} expiring in less than 2 days',
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.orange),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final int count;

  const _SummaryRow({required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '$count package${count != 1 ? 's' : ''} at Endzone',
          style: AppTextStyles.titleMedium,
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s3,
            vertical: AppSpacing.s1,
          ),
          decoration: BoxDecoration(
            color: AppColors.primarySky,
            borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
          ),
          child: Text(
            '$count',
            style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;

  const _EmptyState({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12),
      child: Column(
        children: [
          Icon(icon, size: 64, color: AppColors.greyLight),
          const SizedBox(height: AppSpacing.s4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.greyDesc),
          ),
        ],
      ),
    );
  }
}
