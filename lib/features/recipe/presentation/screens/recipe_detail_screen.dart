import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/constants/app_dimensions.dart';
import 'package:indies_tadka/features/feed/presentation/widgets/feed_placeholders.dart';
import 'package:indies_tadka/shared/widgets/it_button.dart';

class RecipeDetailScreen extends StatelessWidget {
  const RecipeDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final recipe = kFeedRecipes.where((r) => r.id == id).firstOrNull ??
        kFeedRecipes.first;

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 220,
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.saffronFlame,
                ),
                child: Center(
                  child: Text(
                    recipe.emoji,
                    style: const TextStyle(fontSize: 88),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (recipe.isHeritage)
                    Container(
                      margin: const EdgeInsets.only(bottom: AppDimensions.sm),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.sm,
                        vertical: AppDimensions.xs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.heritageBg,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusFull,
                        ),
                      ),
                      child: const Text(
                        'Heritage',
                        style: TextStyle(
                          color: AppColors.heritageGoldSolid,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  Text(
                    recipe.title,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.sm),
                  Text(
                    '${recipe.author} · ${recipe.region} · ${recipe.time}',
                    style: TextStyle(color: AppColors.textSecondary(context)),
                  ),
                  const SizedBox(height: AppDimensions.lg),
                  Text(
                    'A home kitchen favourite — placeholder copy until recipes load from the API.',
                    style: TextStyle(
                      height: 1.5,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.xl),
                  const _Step(n: '1', text: 'Temper mustard and cumin in ghee.'),
                  const _Step(n: '2', text: 'Add onions, then the masala base.'),
                  const _Step(n: '3', text: 'Finish with a slow tadka on top.'),
                  const SizedBox(height: AppDimensions.xl),
                  ITButton(
                    label: 'Fork this recipe',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Forking is not wired yet.'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.n, required this.text});

  final String n;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.saffron,
            child: Text(
              n,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.md),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                height: 1.4,
                color: AppColors.textPrimary(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
