import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../models/package.dart';
import '../../shared/widgets/atoms/gradient_app_bar.dart';
import '../../shared/widgets/atoms/primary_button.dart';
import '../../shared/widgets/atoms/status_badge.dart';

class PackageDetailScreen extends StatefulWidget {
  final Package package;

  const PackageDetailScreen({super.key, required this.package});

  @override
  State<PackageDetailScreen> createState() => _PackageDetailScreenState();
}

class _PackageDetailScreenState extends State<PackageDetailScreen> {
  late Package _package;

  @override
  void initState() {
    super.initState();
    _package = widget.package;
  }

  void _requestReturn() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
        ),
        title: Text('Request Return', style: AppTextStyles.titleMedium),
        content: Text(
          'By requesting a return, the operator will be notified to process the package back to the sender. This action cannot be undone.',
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
                _package = Package(
                  id: _package.id,
                  customerId: _package.customerId,
                  trackingId: _package.trackingId,
                  status: PackageStatus.returnRequested,
                  arrivalDate: _package.arrivalDate,
                  expiryDate: _package.expiryDate,
                  statusHistory: [
                    ..._package.statusHistory,
                    PackageStatusEvent(
                      status: PackageStatus.returnRequested,
                      date: DateTime.now(),
                    ),
                  ],
                );
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Return requested. The operator has been notified.'),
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
    final dateFormat = DateFormat('MMM dd, yyyy');

    return Scaffold(
      appBar: GradientAppBar(
        title: Image.asset('assets/images/endzone_logo_negative.png', height: 28),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _StatusHeader(package: _package),
            const SizedBox(height: AppSpacing.s6),
            if (_package.status == PackageStatus.inPudo)
              _CountdownCard(package: _package),
            if (_package.status == PackageStatus.inPudo)
              const SizedBox(height: AppSpacing.s6),
            _InfoSection(package: _package, dateFormat: dateFormat),
            const SizedBox(height: AppSpacing.s6),
            _Timeline(status: _package.status, statusHistory: _package.statusHistory),
            const SizedBox(height: AppSpacing.s8),
            if (_package.status.canRequestReturn)
              PrimaryButton(
                label: 'Request Return',
                variant: ButtonVariant.danger,
                onPressed: _requestReturn,
              ),
          ],
        ),
      ),
    );
  }
}

class _StatusHeader extends StatelessWidget {
  final Package package;

  const _StatusHeader({required this.package});

  void _viewPhoto(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        pageBuilder: (_, __, ___) => _PhotoViewer(
          photoUrl: package.photoUrl,
          trackingId: package.trackingId,
        ),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  void _showQr(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _QrSheet(package: package),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasPhoto = package.photoUrl != null;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.s5),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primaryMid],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: status info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Status',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.white.withValues(alpha: 0.7),
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: AppSpacing.s2),
                StatusBadge(status: package.status, expiringSoon: package.isExpiringSoon),
                const SizedBox(height: AppSpacing.s3),
                Text(
                  package.trackingId,
                  style: AppTextStyles.titleLarge.copyWith(color: AppColors.white),
                ),
                if (package.orderNumber != null) ...[ 
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.receipt_long_outlined,
                          size: 13, color: AppColors.white.withValues(alpha: 0.6)),
                      const SizedBox(width: 5),
                      Text(
                        'Order: ${package.orderNumber!}',
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.white.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ],
                if (package.reference != null) ...[
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(Icons.tag_outlined,
                          size: 13, color: AppColors.white.withValues(alpha: 0.6)),
                      const SizedBox(width: 5),
                      Text(
                        'Ref: ${package.reference!}',
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.white.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s3),
          // Right: photo + QR buttons stacked
          Column(
            children: [
              // Photo button
              GestureDetector(
                onTap: () => _viewPhoto(context),
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                  ),
                  child: hasPhoto
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusDefault - 1),
                          child: Image.network(
                            package.photoUrl!,
                            fit: BoxFit.cover,
                            loadingBuilder: (_, child, progress) => progress == null
                                ? child
                                : const Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white54,
                                    ),
                                  ),
                            errorBuilder: (_, __, ___) => const _PhotoPlaceholder(),
                          ),
                        )
                      : const _PhotoPlaceholder(),
                ),
              ),
              // QR button — only for pickable packages
              if (package.status.canRequestReturn || package.status == PackageStatus.inPudo) ...[
                const SizedBox(height: AppSpacing.s2),
                GestureDetector(
                  onTap: () => _showQr(context),
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.qr_code_rounded,
                            size: 24, color: AppColors.white.withValues(alpha: 0.85)),
                        const SizedBox(height: 3),
                        Text(
                          'QR',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.white.withValues(alpha: 0.6),
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _CountdownCard extends StatelessWidget {
  final Package package;

  const _CountdownCard({required this.package});

  @override
  Widget build(BuildContext context) {
    final daysLeft = package.daysLeft;
    final isUrgent = daysLeft <= 2;
    final color = isUrgent ? AppColors.orange : AppColors.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
      ),
      child: Row(
        children: [
          Icon(
            isUrgent ? Icons.warning_amber_rounded : Icons.schedule,
            color: color,
            size: 32,
          ),
          const SizedBox(width: AppSpacing.s4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                daysLeft <= 0
                    ? 'Expires today'
                    : '$daysLeft day${daysLeft != 1 ? 's' : ''} left',
                style: AppTextStyles.headlineMedium.copyWith(color: color),
              ),
              Text(
                'to pick up your package',
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.greyDesc),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  final Package package;
  final DateFormat dateFormat;

  const _InfoSection({required this.package, required this.dateFormat});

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
        children: [
          _DetailRow(
            label: 'Arrived at Endzone',
            value: dateFormat.format(package.arrivalDate),
            icon: Icons.arrow_downward_rounded,
          ),
          const Divider(height: 1, color: AppColors.outlineVariant),
          _DetailRow(
            label: 'Expiry Date',
            value: dateFormat.format(package.expiryDate),
            icon: Icons.event_outlined,
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _DetailRow({required this.label, required this.value, required this.icon});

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
                Text(label,
                    style: AppTextStyles.labelSmall.copyWith(color: AppColors.greyLabel)),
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

class _Timeline extends StatelessWidget {
  final PackageStatus status;
  final List<PackageStatusEvent> statusHistory;

  const _Timeline({required this.status, required this.statusHistory});

  static const _steps = [
    (PackageStatus.pending, 'Pending', 'Package registered in the system'),
    (PackageStatus.inPudo, 'At Endzone', 'Available for pickup at the location'),
    (PackageStatus.delivered, 'Delivered', 'Successfully picked up'),
  ];

  // Return steps to show: normal flow OR return flow
  List<(PackageStatus, String, String)> get _visibleSteps {
    if (status == PackageStatus.returnRequested || status == PackageStatus.returned) {
      return [
        (PackageStatus.pending, 'Pending', 'Package registered in the system'),
        (PackageStatus.inPudo, 'At Endzone', 'Available for pickup at the location'),
        (PackageStatus.returnRequested, 'Return Requested', 'Return process initiated'),
        if (status == PackageStatus.returned)
          (PackageStatus.returned, 'Returned', 'Package returned to sender'),
      ];
    }
    return _steps;
  }

  DateTime? _dateFor(PackageStatus s) {
    try {
      return statusHistory.lastWhere((e) => e.status == s).date;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy • hh:mm a');
    final steps = _visibleSteps;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Status History', style: AppTextStyles.titleMedium),
        const SizedBox(height: AppSpacing.s4),
        ...steps.asMap().entries.map((entry) {
          final i = entry.key;
          final (stepStatus, stepLabel, stepDesc) = entry.value;
          final isActive = _isReached(stepStatus);
          final isLast = i == steps.length - 1;
          final eventDate = _dateFor(stepStatus);

          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 32,
                  child: Column(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: isActive ? AppColors.primary : AppColors.outlineVariant,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isActive ? Icons.check : Icons.circle,
                          size: isActive ? 14 : 6,
                          color: AppColors.white,
                        ),
                      ),
                      if (!isLast)
                        Expanded(
                          child: Container(
                            width: 2,
                            color: isActive && _isReached(steps[i + 1].$1)
                                ? AppColors.primary
                                : AppColors.outlineVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.s5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stepLabel,
                          style: AppTextStyles.labelLarge.copyWith(
                            color: isActive ? AppColors.textPrimary : AppColors.greyLight,
                          ),
                        ),
                        Text(
                          stepDesc,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: isActive ? AppColors.greyDesc : AppColors.greyLight,
                          ),
                        ),
                        if (isActive && eventDate != null) ...[  
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(
                                Icons.access_time_rounded,
                                size: 11,
                                color: AppColors.primary.withValues(alpha: 0.7),
                              ),
                              const SizedBox(width: 3),
                              Text(
                                dateFormat.format(eventDate),
                                style: AppTextStyles.bodySmall.copyWith(
                                  fontSize: 11,
                                  color: AppColors.primary.withValues(alpha: 0.8),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  bool _isReached(PackageStatus step) {
    const order = [
      PackageStatus.pending,
      PackageStatus.inPudo,
      PackageStatus.delivered,
      PackageStatus.returnRequested,
      PackageStatus.returned,
    ];
    final currentIdx = order.indexOf(status);
    final stepIdx = order.indexOf(step);
    if (step == PackageStatus.delivered &&
        (status == PackageStatus.returnRequested || status == PackageStatus.returned)) {
      return false;
    }
    return stepIdx <= currentIdx;
  }
}
// ─────────────────────────────────────────────
//  Package photo placeholder icon
// ─────────────────────────────────────────────
class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.photo_camera_outlined,
            size: 26, color: AppColors.white.withValues(alpha: 0.6)),
        const SizedBox(height: 4),
        Text(
          'Photo',
          style: AppTextStyles.labelSmall.copyWith(
            color: AppColors.white.withValues(alpha: 0.5),
            fontSize: 9,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  Fullscreen photo viewer
// ─────────────────────────────────────────────
class _PhotoViewer extends StatelessWidget {
  final String? photoUrl;
  final String trackingId;

  const _PhotoViewer({required this.photoUrl, required this.trackingId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Package Photo',
              style: AppTextStyles.titleMedium.copyWith(color: Colors.white),
            ),
            Text(
              trackingId,
              style: AppTextStyles.labelSmall.copyWith(
                color: Colors.white54,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      body: photoUrl != null
          ? InteractiveViewer(
              minScale: 0.8,
              maxScale: 5.0,
              child: Center(
                child: Image.network(
                  photoUrl!,
                  fit: BoxFit.contain,
                  loadingBuilder: (_, child, progress) => progress == null
                      ? child
                      : Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(
                                value: progress.expectedTotalBytes != null
                                    ? progress.cumulativeBytesLoaded /
                                        progress.expectedTotalBytes!
                                    : null,
                                color: AppColors.primary,
                              ),
                              const SizedBox(height: 12),
                              Text('Loading photo...',
                                  style: AppTextStyles.bodySmall
                                      .copyWith(color: Colors.white54)),
                            ],
                          ),
                        ),
                  errorBuilder: (_, __, ___) => Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.broken_image_outlined,
                            size: 64, color: Colors.white30),
                        const SizedBox(height: 12),
                        Text('Could not load photo',
                            style: AppTextStyles.bodyMedium
                                .copyWith(color: Colors.white54)),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.photo_camera_outlined,
                      size: 72, color: Colors.white24),
                  const SizedBox(height: 16),
                  Text(
                    'No photo available',
                    style: AppTextStyles.bodyLarge.copyWith(color: Colors.white38),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The operator has not uploaded a photo yet.',
                    style: AppTextStyles.bodySmall.copyWith(color: Colors.white24),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
    );
  }
}

// ─────────────────────────────────────────────
//  QR Code bottom sheet for delivery confirmation
// ─────────────────────────────────────────────
class _QrSheet extends StatelessWidget {
  final Package package;

  const _QrSheet({required this.package});

  /// QR payload: JSON-like string with tracking, order and customer ID
  String get _qrData {
    final parts = <String>['TRK:${package.trackingId}'];
    if (package.orderNumber != null) parts.add('ORD:${package.orderNumber}');
    if (package.reference != null) parts.add('REF:${package.reference}');
    parts.add('CID:${package.customerId}');
    return parts.join('|');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: AppColors.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),

          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0077FF).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.qr_code_2_rounded,
                    color: Color(0xFF0077FF), size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Delivery QR Code',
                        style: AppTextStyles.titleMedium),
                    Text(
                      'Show this to the Endzone operator to confirm pickup',
                      style: AppTextStyles.bodySmall
                          .copyWith(color: AppColors.greyDesc),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // QR code
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.outlineVariant, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: QrImageView(
              data: _qrData,
              version: QrVersions.auto,
              size: 220,
              backgroundColor: Colors.white,
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: Color(0xFF0F1D3A),
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: Color(0xFF0F1D3A),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Package info below QR
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _QrInfoRow(
                  icon: Icons.local_shipping_outlined,
                  label: 'Tracking',
                  value: package.trackingId,
                ),
                if (package.orderNumber != null) ...[
                  const SizedBox(height: 6),
                  _QrInfoRow(
                    icon: Icons.receipt_long_outlined,
                    label: 'Order',
                    value: package.orderNumber!,
                  ),
                ],
                if (package.reference != null) ...[
                  const SizedBox(height: 6),
                  _QrInfoRow(
                    icon: Icons.tag_outlined,
                    label: 'Reference',
                    value: package.reference!,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Note
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info_outline_rounded,
                  size: 14, color: AppColors.greyLight),
              const SizedBox(width: 6),
              Text(
                'Valid for one-time pickup confirmation',
                style: AppTextStyles.labelSmall
                    .copyWith(color: AppColors.greyLight),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QrInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _QrInfoRow({
    required this.icon, required this.label, required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.greyDesc),
        const SizedBox(width: 6),
        Text('$label: ',
            style: AppTextStyles.labelSmall
                .copyWith(color: AppColors.greyDesc)),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.labelSmall
                .copyWith(color: AppColors.textPrimary),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
