import 'package:go_router/go_router.dart';

import 'features/home/home_screen.dart';
import 'features/schedule/schedule_screen.dart';
import 'features/groups/groups_screen.dart';
import 'features/bracket/bracket_screen.dart';
import 'features/venues/venues_screen.dart';

/// Top-level route table — mirrors the Ember app's router map so
/// feature names line up across web and mobile.
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (_, _) => const HomeScreen(),
    ),
    GoRoute(
      path: '/schedule',
      name: 'schedule',
      builder: (_, _) => const ScheduleScreen(),
    ),
    GoRoute(
      path: '/groups',
      name: 'groups',
      builder: (_, _) => const GroupsScreen(),
    ),
    GoRoute(
      path: '/bracket',
      name: 'bracket',
      builder: (_, _) => const BracketScreen(),
    ),
    GoRoute(
      path: '/venues',
      name: 'venues',
      builder: (_, _) => const VenuesScreen(),
    ),
  ],
);
