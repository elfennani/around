import 'package:around/features/discover/presentation/discover_screen.dart';
import 'package:around/features/events/presentation/event_details_screen.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => DiscoverScreen()),
    GoRoute(
      path: "/event/:id",
      builder: (context, state) =>
          EventDetailsScreen(id: state.pathParameters["id"]!),
    ),
  ],
);
