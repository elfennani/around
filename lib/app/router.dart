import 'package:around/core/widgets/main_scaffold.dart';
import 'package:around/features/auth/presentation/login_screen.dart';
import 'package:around/features/auth/presentation/signup_screen.dart';
import 'package:around/features/discover/presentation/discover_screen.dart';
import 'package:around/features/events/presentation/create_event/create_event_screen.dart';
import 'package:around/features/events/presentation/event_details_screen.dart';
import 'package:around/features/profile/presentation/profile_screen.dart';
import 'package:around/features/saved/presentation/saved_screen.dart';
import 'package:around/features/tickets/presentation/tickets_screen.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: "/",
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScaffold(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/', builder: (context, state) => DiscoverScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/saved', builder: (context, state) => SavedScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: "/event/new",
      builder: (context, state) => CreateEventScreen(),
    ),
    GoRoute(
      path: "/event/:id",
      builder: (context, state) =>
          EventDetailsScreen(id: state.pathParameters["id"]!),
    ),
    GoRoute(path: "/auth/login", builder: (_, _) => LoginScreen()),
    GoRoute(path: "/auth/signup", builder: (_, _) => SignUpScreen()),
    GoRoute(path: "/tickets", builder: (_, _) => TicketsScreen()),
  ],
);
