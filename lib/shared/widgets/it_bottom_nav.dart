import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/router/app_router.dart';

class ITBottomNav extends StatelessWidget {
  final Widget child;

  const ITBottomNav({
    super.key,
    required this.child,
  });

  static const List<_TabItem> _tabs = [
    _TabItem(
      route: AppRouter.feed,
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    _TabItem(
      route: AppRouter.search,
      label: 'Discover',
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore_rounded,
    ),
    _TabItem(
      route: AppRouter.create,
      label: 'Create',
      icon: Icons.add_circle_outline_rounded,
      activeIcon: Icons.add_circle_rounded,
    ),
    _TabItem(
      route: AppRouter.tasteMap,
      label: 'Map',
      icon: Icons.map_outlined,
      activeIcon: Icons.map_rounded,
    ),
    _TabItem(
      route: AppRouter.profile,
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final index = _tabs.indexWhere(
      (tab) => location.startsWith(tab.route),
    );
    return index == -1 ? 0 : index;
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _currentIndex(context);

    return Scaffold(
      body: child,
      bottomNavigationBar: _buildBottomNav(context, currentIndex),
    );
  }

  Widget _buildBottomNav(BuildContext context, int currentIndex) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        border: Border(
          top: BorderSide(
            color: AppColors.border(context),
            width: 0.5,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.surface(context),
        selectedItemColor: AppColors.saffron,
        unselectedItemColor: AppColors.textSubtle(context),
        selectedFontSize: 12,
        unselectedFontSize: 12,
        onTap: (index) => context.go(_tabs[index].route),
        items: _tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final tab = entry.value;
          if (index == 2) {
            return _buildCreateTab();
          }
          return BottomNavigationBarItem(
            icon: Icon(tab.icon),
            activeIcon: Icon(tab.activeIcon, color: AppColors.saffron),
            label: tab.label,
          );
        }).toList(),
      ),
    );
  }

  BottomNavigationBarItem _buildCreateTab() {
    return BottomNavigationBarItem(
      label: 'Create',
      icon: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.warmGrey200,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(
          Icons.add_rounded,
          color: AppColors.warmGrey400,
          size: 22,
        ),
      ),
      activeIcon: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: AppColors.saffron,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(
          Icons.add_rounded,
          color: Colors.white,
          size: 22,
        ),
      ),
    );
  }
}

class _TabItem {
  final String route;
  final String label;
  final IconData icon;
  final IconData activeIcon;

  const _TabItem({
    required this.route,
    required this.label,
    required this.icon,
    required this.activeIcon,
  });
}
