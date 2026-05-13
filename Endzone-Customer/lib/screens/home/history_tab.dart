import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../data/mock_data.dart';
import '../../shared/widgets/atoms/package_card.dart';
import '../package/package_detail_screen.dart';

class HistoryTab extends StatelessWidget {
  const HistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    final packages = mockHistoryPackages;

    if (packages.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.defaultPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.history, size: 64, color: AppColors.greyLight),
              SizedBox(height: AppSpacing.s4),
              Text(
                'Your history will appear here',
                style: TextStyle(color: AppColors.greyDesc),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.defaultPadding),
      itemCount: packages.length,
      itemBuilder: (context, i) => PackageCard(
        package: packages[i],
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => PackageDetailScreen(package: packages[i])),
        ),
      ),
    );
  }
}
