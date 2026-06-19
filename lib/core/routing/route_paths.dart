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
}
