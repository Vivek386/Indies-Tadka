import 'package:flutter/material.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/constants/app_dimensions.dart';
import 'package:indies_tadka/features/feed/presentation/widgets/feed_placeholders.dart';

class StoryRow extends StatelessWidget {
  const StoryRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppDimensions.storySize + 28,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
        itemCount: kStoryLabels.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppDimensions.sm),
        itemBuilder: (context, index) {
          final isYou = index == 0;
          return Column(
            children: [
              Container(
                width: AppDimensions.storySize,
                height: AppDimensions.storySize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isYou ? null : AppColors.saffronFlame,
                  color: isYou ? AppColors.surfaceElevated(context) : null,
                  border: isYou
                      ? Border.all(color: AppColors.saffron, width: 1.5)
                      : null,
                ),
                padding: const EdgeInsets.all(2.5),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surface(context),
                  ),
                  child: Icon(
                    isYou ? Icons.add_rounded : Icons.restaurant_rounded,
                    color: AppColors.saffron,
                    size: AppDimensions.iconMd,
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.xs),
              Text(
                kStoryLabels[index],
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary(context),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
