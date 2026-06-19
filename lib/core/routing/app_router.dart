import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/widgets/placeholder_screen.dart';
import 'route_paths.dart';

/// Root router, exposed as a provider so screens/tests can override it and
/// so the redirect logic can later depend on auth-state providers without
/// main.dart knowing anything about that wiring.
///
/// Feature screens are intentionally NOT wired in yet — each route below
/// points at [PlaceholderScreen] so the app is navigable and compilable
/// today. Swap each `builder` for the real screen as each feature lands,
/// per the Implementation Architecture's build order (§16).
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RoutePaths.splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Splash',
          subtitle: 'Resolving session…',
        ),
      ),
      GoRoute(
        path: RoutePaths.login,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Login',
        ),
      ),
      GoRoute(
        path: RoutePaths.blocked,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Access Pending',
          subtitle: 'Contact your administrator to be assigned a role.',
        ),
      ),
    ],

    // TODO(auth-phase): once AuthRepository + the claims stream exist
    // (Implementation Architecture §3/§6), replace this with the real
    // redirect chain:
    //   1. no session            -> RoutePaths.login
    //   2. session, claims unresolved -> stay on RoutePaths.splash
    //   3. session, no role/colony    -> RoutePaths.blocked
    //   4. session + role resolved    -> role-scoped shell
    redirect: (context, state) => null,
  );
});
