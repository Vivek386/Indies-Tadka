import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:indies_tadka/features/auth/presentation/screens/login_screen.dart';
import 'package:indies_tadka/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:indies_tadka/features/auth/presentation/screens/signup_screen.dart';
import 'package:indies_tadka/features/auth/presentation/screens/splash_screen.dart';
import 'package:indies_tadka/features/feed/presentation/screens/feed_screen.dart';
import 'package:indies_tadka/features/profile/presentation/screens/profile_screen.dart';
import 'package:indies_tadka/features/recipe/presentation/screens/create_recipe_screen.dart';
import 'package:indies_tadka/features/recipe/presentation/screens/recipe_detail_screen.dart';
import 'package:indies_tadka/features/search/presentation/screens/search_screen.dart';
import 'package:indies_tadka/features/taste_map/presentation/screens/taste_map_screen.dart';
import 'package:indies_tadka/shared/widgets/it_bottom_nav.dart';

abstract class AppRouter {
  AppRouter._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';

  static const String feed = '/feed';
  static const String search = '/search';
  static const String create = '/create';
  static const String tasteMap = '/map';
  static const String profile = '/profile';

  static const String recipeDetail = '/recipe/:id';
  static const String recipeLineage = '/recipe/:id/lineage';
  static const String aiChef = '/ai-chef';
  static const String heritage = '/heritage';
  static const String community = '/community';
  static const String chat = '/chat/:id';
  static const String cookoff = '/cookoff';
  static const String settings = '/settings';

  static String recipePath(String id) => '/recipe/$id';

  static final GlobalKey<NavigatorState> _rootKey = GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> _shellKey =
      GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: splash,
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Page not found : ${state.uri}')),
    ),
    redirect: (context, state) => null,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: signup,
        builder: (context, state) => const SignupScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellKey,
        builder: (context, state, child) => ITBottomNav(child: child),
        routes: [
          GoRoute(
            path: feed,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: FeedScreen(),
            ),
          ),
          GoRoute(
            path: search,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SearchScreen(),
            ),
          ),
          GoRoute(
            path: create,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: CreateRecipeScreen(),
            ),
          ),
          GoRoute(
            path: tasteMap,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: TasteMapScreen(),
            ),
          ),
          GoRoute(
            path: profile,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfileScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: recipeDetail,
        parentNavigatorKey: _rootKey,
        builder: (context, state) => RecipeDetailScreen(
          id: state.pathParameters['id'] ?? '',
        ),
      ),
    ],
  );
}
