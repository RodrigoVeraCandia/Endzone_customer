import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_text_styles.dart';
import '../../../models/package.dart';
import 'status_badge.dart';

class PackageCard extends StatelessWidget {
  final Package package;
  final VoidCallback? onTap;

  const PackageCard({
    super.key,
    required this.package,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy');

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: AppSpacing.cardMarginV),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      package.trackingId,
                      style: AppTextStyles.labelLarge.copyWith(
                        color: AppColors.textPrimary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s2),
                  StatusBadge(
                    status: package.status,
                    expiringSoon: package.isExpiringSoon,
                  ),
                ],
              ),
              if (package.orderNumber != null) ...[
                const SizedBox(height: 4),
                _InfoChip(
                  icon: Icons.receipt_long_outlined,
                  label: 'Order: ${package.orderNumber!}',
                ),
              ],
              if (package.reference != null) ...[
                const SizedBox(height: 2),
                _InfoChip(
                  icon: Icons.tag_outlined,
                  label: 'Ref: ${package.reference!}',
                ),
              ],
              const SizedBox(height: AppSpacing.s3),
              const Divider(height: 1, color: AppColors.outlineVariant),
              const SizedBox(height: AppSpacing.s3),
              _InfoChip(
                icon: Icons.calendar_today_outlined,
                label: 'Arrived: ${dateFormat.format(package.arrivalDate)}',
              ),
              if (package.status == PackageStatus.inPudo) ...[
                const SizedBox(height: AppSpacing.s2),
                _DaysLeftChip(daysLeft: package.daysLeft),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.greyDesc),
        const SizedBox(width: AppSpacing.s1),
        Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.greyDesc)),
      ],
    );
  }
}

class _DaysLeftChip extends StatelessWidget {
  final int daysLeft;

  const _DaysLeftChip({required this.daysLeft});

  @override
  Widget build(BuildContext context) {
    final isUrgent = daysLeft <= 2;
    final color = isUrgent ? AppColors.orange : AppColors.primary;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s2,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUrgent ? Icons.warning_amber_rounded : Icons.schedule,
            size: 12,
            color: color,
          ),
          const SizedBox(width: 3),
          Text(
            daysLeft <= 0
                ? 'Expires today'
                : '$daysLeft day${daysLeft != 1 ? 's' : ''} left',
            style: AppTextStyles.labelSmall.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
