import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/constants/app_dimensions.dart';
import 'package:indies_tadka/core/constants/app_strings.dart';
import 'package:indies_tadka/core/router/app_router.dart';
import 'package:indies_tadka/features/feed/presentation/widgets/feed_placeholders.dart';
import 'package:indies_tadka/features/feed/presentation/widgets/recipe_card.dart';
import 'package:indies_tadka/features/feed/presentation/widgets/story_row.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppDimensions.md,
                  AppDimensions.md,
                  AppDimensions.md,
                  AppDimensions.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.appName,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.saffron,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.xs),
                    Text(
                      AppStrings.feedGreeting,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary(context),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.xs),
                    Text(
                      AppStrings.feedSubtitle,
                      style: TextStyle(
                        color: AppColors.textSecondary(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(bottom: AppDimensions.md),
                child: StoryRow(),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppDimensions.md,
                0,
                AppDimensions.md,
                AppDimensions.xl,
              ),
              sliver: SliverList.separated(
                itemCount: kFeedRecipes.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppDimensions.md),
                itemBuilder: (context, index) {
                  final recipe = kFeedRecipes[index];
                  return RecipeCard(
                    recipe: recipe,
                    onTap: () => context.push(
                      AppRouter.recipePath(recipe.id),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
