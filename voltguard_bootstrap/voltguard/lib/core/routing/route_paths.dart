/// Centralized route path constants. Feature modules import this rather
/// than hardcoding strings, so a path rename is a one-file change.
///
/// Role-scoped trees (`/:role/...`) and the rest of the table are added in
/// the navigation phase once the corresponding feature screens exist — see
/// Implementation Architecture §6. Only the pre-auth paths needed for a
/// compilable foundation are defined here.
class RoutePaths {
  RoutePaths._();

  static const String splash = '/splash';
  static const String login = '/login';
  static const String blocked = '/blocked';
  static const String digitalTwin = '/digital-twin';
  static const String commandCenter = '/command-center';
  static const String houseDetail = '/house-detail';
  static const String incidentReplay = '/incident-replay';
  static const String incidentCenter = '/incident-center';
  static const String revenueAnalytics = '/revenue-analytics';
  static const String interventionSimulator = '/intervention-simulator';
  static const String auifDashboard = '/auif-dashboard';
}
