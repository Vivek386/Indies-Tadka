import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/constants/app_dimensions.dart';
import 'package:indies_tadka/core/constants/app_strings.dart';
import 'package:indies_tadka/core/router/app_router.dart';
import 'package:indies_tadka/features/feed/presentation/widgets/feed_placeholders.dart';
import 'package:indies_tadka/features/feed/presentation/widgets/recipe_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const _filters = [
    'All',
    'North',
    'South',
    'East',
    'West',
    'Heritage',
    'Veg',
  ];
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppDimensions.md),
              child: TextField(
                decoration: InputDecoration(
                  hintText: AppStrings.searchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                ),
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.md,
                ),
                itemCount: _filters.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppDimensions.sm),
                itemBuilder: (context, index) {
                  final selected = index == _selected;
                  return ChoiceChip(
                    label: Text(_filters[index]),
                    selected: selected,
                    onSelected: (_) => setState(() => _selected = index),
                    selectedColor: AppColors.saffron,
                    labelStyle: TextStyle(
                      color: selected
                          ? Colors.white
                          : AppColors.textPrimary(context),
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: AppColors.surface(context),
                    showCheckmark: false,
                  );
                },
              ),
            ),
            const SizedBox(height: AppDimensions.md),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(AppDimensions.md),
                itemCount: kFeedRecipes.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppDimensions.md),
                itemBuilder: (context, index) {
                  return RecipeCard(
                    recipe: kFeedRecipes[index],
                    onTap: () => context.push(
                      AppRouter.recipePath(kFeedRecipes[index].id),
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
