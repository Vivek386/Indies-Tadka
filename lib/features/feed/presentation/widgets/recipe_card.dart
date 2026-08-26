import 'package:flutter/material.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/constants/app_dimensions.dart';
import 'package:indies_tadka/features/feed/presentation/widgets/feed_placeholders.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
  });

  final FeedRecipe recipe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppDimensions.recipeCardHeight,
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: AppDimensions.recipeCardImageHeight,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: AppColors.turmericSunrise,
                    ),
                    child: Center(
                      child: Text(
                        recipe.emoji,
                        style: const TextStyle(fontSize: 64),
                      ),
                    ),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(gradient: AppColors.darkScrim),
                  ),
                  if (recipe.isHeritage)
                    Positioned(
                      top: AppDimensions.sm,
                      left: AppDimensions.sm,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.sm,
                          vertical: AppDimensions.xs,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppColors.heritageGold,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusFull,
                          ),
                        ),
                        child: const Text(
                          "Dadi's recipe",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    left: AppDimensions.md,
                    right: AppDimensions.md,
                    bottom: AppDimensions.sm,
                    child: Text(
                      recipe.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: AppDimensions.avatarSm / 2,
                    backgroundColor: AppColors.turmericSoft,
                    child: Text(
                      recipe.author.characters.first,
                      style: const TextStyle(
                        color: AppColors.saffronDeep,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipe.author,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary(context),
                          ),
                        ),
                        Text(
                          '${recipe.region} · ${recipe.time}',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.favorite_border_rounded, size: 22),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
