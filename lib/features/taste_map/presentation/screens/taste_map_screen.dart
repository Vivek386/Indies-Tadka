import 'package:flutter/material.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/constants/app_dimensions.dart';
import 'package:indies_tadka/core/constants/app_strings.dart';

class TasteMapScreen extends StatelessWidget {
  const TasteMapScreen({super.key});

  static const _regions = [
    ('North', 'Wazwan, dal makhani, tandoor', AppColors.regionNorth),
    ('South', 'Sadya, dosa, chettinad', AppColors.regionSouth),
    ('East', 'Shorshe, pitha, momo', AppColors.regionEast),
    ('West', 'Dhokla, sol kadhi, pav', AppColors.regionWest),
    ('Central', 'Poha, bhutte ka kees', AppColors.regionCentral),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimensions.md),
          children: [
            Text(
              AppStrings.mapTitle,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary(context),
              ),
            ),
            const SizedBox(height: AppDimensions.xs),
            Text(
              'Tap a region — the interactive map comes next.',
              style: TextStyle(color: AppColors.textSecondary(context)),
            ),
            const SizedBox(height: AppDimensions.lg),
            ..._regions.map((region) {
              final (name, dishes, color) = region;
              return Padding(
                padding: const EdgeInsets.only(bottom: AppDimensions.md),
                child: Container(
                  padding: const EdgeInsets.all(AppDimensions.md),
                  decoration: BoxDecoration(
                    color: AppColors.surface(context),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                    border: Border(
                      left: BorderSide(color: color, width: 5),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                            const SizedBox(height: AppDimensions.xs),
                            Text(
                              dishes,
                              style: TextStyle(
                                color: AppColors.textSecondary(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right_rounded, color: color),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
