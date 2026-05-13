import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_text_styles.dart';
import '../../../models/package.dart';

class StatusBadge extends StatelessWidget {
  final PackageStatus status;
  final bool expiringSoon;

  const StatusBadge({
    super.key,
    required this.status,
    this.expiringSoon = false,
  });

  @override
  Widget build(BuildContext context) {
    final (label, color) = _resolve();
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s3,
        vertical: AppSpacing.s1,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(color: color),
      ),
    );
  }

  (String, Color) _resolve() {
    if (expiringSoon) return ('Expiring Soon', AppColors.orange);
    switch (status) {
      case PackageStatus.inPudo:
        return ('At Endzone', const Color(0xFF0077FF));
      case PackageStatus.pending:
        return ('Pending', AppColors.greyDesc);
      case PackageStatus.delivered:
        return ('Delivered', AppColors.greenActive);
      case PackageStatus.returnRequested:
        return ('Return Requested', AppColors.red);
      case PackageStatus.returned:
        return ('Returned', AppColors.red);
    }
  }
}
