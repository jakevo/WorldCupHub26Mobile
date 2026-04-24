import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme.dart';

/// Common chrome wrapping every top-level screen:
/// - crimson gradient header with brand + page title
/// - bottom nav with five primary destinations
///
/// Screens render their own body inside `child`.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.title,
    required this.child,
    this.currentIndex = 0,
  });

  final String title;
  final Widget child;
  final int currentIndex;

  static const _destinations = [
    (_TabDest(label: 'Home', icon: Icons.home_outlined, route: '/')),
    (_TabDest(label: 'Schedule', icon: Icons.event_outlined, route: '/schedule')),
    (_TabDest(label: 'Groups', icon: Icons.grid_view_outlined, route: '/groups')),
    (_TabDest(label: 'Bracket', icon: Icons.account_tree_outlined, route: '/bracket')),
    (_TabDest(label: 'Venues', icon: Icons.place_outlined, route: '/venues')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [WcColors.accent, Color(0xFF8B0E2E)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                        colors: [WcColors.accent, WcColors.accent2],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(Icons.emoji_events,
                        color: WcColors.gold, size: 26),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'World Cup 26',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800),
                        ),
                        Text(
                          title,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (i) {
          final route = _destinations[i].route;
          if (GoRouterState.of(context).matchedLocation != route) {
            context.go(route);
          }
        },
        destinations: [
          for (final d in _destinations)
            NavigationDestination(icon: Icon(d.icon), label: d.label),
        ],
      ),
    );
  }
}

class _TabDest {
  final String label;
  final IconData icon;
  final String route;
  const _TabDest({required this.label, required this.icon, required this.route});
}
