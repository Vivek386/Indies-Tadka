import 'package:flutter/material.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/constants/app_dimensions.dart';
import 'package:indies_tadka/core/constants/app_strings.dart';
import 'package:indies_tadka/shared/widgets/it_button.dart';
import 'package:indies_tadka/shared/widgets/it_text_field.dart';

class CreateRecipeScreen extends StatelessWidget {
  const CreateRecipeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimensions.md),
          children: [
            Text(
              AppStrings.createTitle,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary(context),
              ),
            ),
            const SizedBox(height: AppDimensions.xs),
            Text(
              AppStrings.createSubtitle,
              style: TextStyle(color: AppColors.textSecondary(context)),
            ),
            const SizedBox(height: AppDimensions.lg),
            Container(
              height: 160,
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated(context),
                borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                border: Border.all(
                  color: AppColors.border(context),
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_photo_alternate_outlined,
                    size: AppDimensions.iconLg,
                    color: AppColors.saffron,
                  ),
                  const SizedBox(height: AppDimensions.sm),
                  Text(
                    'Add a photo or video',
                    style: TextStyle(color: AppColors.textSecondary(context)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.lg),
            const ITTextField(
              label: 'Recipe name',
              prefixIcon: Icons.restaurant_menu_rounded,
            ),
            const SizedBox(height: AppDimensions.md),
            const ITTextField(
              label: 'The story behind this dish',
              maxLines: 4,
            ),
            const SizedBox(height: AppDimensions.md),
            Text(
              'Region',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary(context),
              ),
            ),
            const SizedBox(height: AppDimensions.sm),
            Wrap(
              spacing: AppDimensions.sm,
              children: const [
                Chip(label: Text('North')),
                Chip(label: Text('South')),
                Chip(label: Text('East')),
                Chip(label: Text('West')),
                Chip(label: Text('Central')),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            ITButton(
              label: 'Save draft',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Publishing comes after the API is wired.'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
