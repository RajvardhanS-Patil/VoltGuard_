/// Build flavors. Drives which Firebase project, API endpoints, and
/// feature-flag defaults are active. Set via `--dart-define=FLAVOR=dev`
/// (wire this into your launch configurations / CI matrix).
enum Flavor { dev, staging, prod }

class AppConfig {
  AppConfig._();

  static const String _flavorString = String.fromEnvironment(
    'FLAVOR',
    defaultValue: 'dev',
  );

  static Flavor get flavor {
    switch (_flavorString) {
      case 'prod':
        return Flavor.prod;
      case 'staging':
        return Flavor.staging;
      default:
        return Flavor.dev;
    }
  }

  static bool get isProd => flavor == Flavor.prod;

  static const String appName = 'VoltGuard';

  /// Whether to point Firebase services at the local Emulator Suite.
  /// Defaults to true for dev so no developer touches production data
  /// by accident.
  static bool get useFirebaseEmulator => flavor == Flavor.dev;
}
