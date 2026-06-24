import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auif/presentation/auif_dashboard_page.dart';
import '../../features/command_center/presentation/command_center_page.dart';
import '../../features/digital_twin/presentation/digital_twin_page.dart';
import '../../features/house_detail/presentation/house_detail_page.dart';
import '../../features/incident_center/presentation/incident_center_page.dart';
import '../../features/incident_replay/presentation/incident_replay_page.dart';
import '../../features/intervention_simulator/presentation/intervention_simulator_page.dart';
import '../../features/revenue_analytics/presentation/revenue_analytics_page.dart';
import '../../shared/widgets/placeholder_screen.dart';
import 'route_paths.dart';
import 'package:flutter/material.dart';

CustomTransitionPage<T> buildPageWithDefaultTransition<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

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
    initialLocation: RoutePaths.commandCenter,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const PlaceholderScreen(title: 'Splash Screen'),
        ),
      ),
      GoRoute(
        path: RoutePaths.login,
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const PlaceholderScreen(title: 'Login'),
        ),
      ),
      GoRoute(
        path: RoutePaths.blocked,
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const PlaceholderScreen(
            title: 'Access Pending',
            subtitle: 'Contact your administrator to be assigned a role.',
          ),
        ),
      ),
      GoRoute(
        path: RoutePaths.digitalTwin,
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const DigitalTwinPage(),
        ),
      ),
      GoRoute(
        path: RoutePaths.commandCenter,
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const CommandCenterPage(),
        ),
      ),
      GoRoute(
        path: '\${RoutePaths.houseDetail}/:id',
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: HouseDetailPage(nodeId: state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '\${RoutePaths.incidentReplay}/:incidentId',
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: IncidentReplayPage(incidentId: state.pathParameters['incidentId']!),
        ),
      ),
      GoRoute(
        path: RoutePaths.incidentCenter,
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const IncidentCenterPage(),
        ),
      ),
      GoRoute(
        path: RoutePaths.revenueAnalytics,
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const RevenueAnalyticsPage(),
        ),
      ),
      GoRoute(
        path: '${RoutePaths.interventionSimulator}/:nodeId',
        pageBuilder: (context, state) {
          final nodeId = state.pathParameters['nodeId']!;
          return buildPageWithDefaultTransition(
            context: context,
            state: state,
            child: InterventionSimulatorPage(nodeId: nodeId),
          );
        },
      ),
      GoRoute(
        path: RoutePaths.auifDashboard,
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const AuifDashboardPage(),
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
