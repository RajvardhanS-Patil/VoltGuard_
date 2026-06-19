import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Single observation seam for every provider in the app.
///
/// In dev/staging this logs lifecycle + errors for visibility. In prod,
/// [providerDidFail] is the hook where unexpected provider errors should be
/// forwarded to CrashReportingService once the service layer lands
/// (Implementation Architecture §9) — wired here so no individual feature
/// has to remember to report its own provider errors.
class AppProviderObserver extends ProviderObserver {
  @override
  void didAddProvider(
    ProviderBase<Object?> provider,
    Object? value,
    ProviderContainer container,
  ) {
    if (kDebugMode) {
      debugPrint('[Riverpod] added: ${_label(provider)}');
    }
  }

  @override
  void didDisposeProvider(
    ProviderBase<Object?> provider,
    ProviderContainer container,
  ) {
    if (kDebugMode) {
      debugPrint('[Riverpod] disposed: ${_label(provider)}');
    }
  }

  @override
  void providerDidFail(
    ProviderBase<Object?> provider,
    Object error,
    StackTrace stackTrace,
    ProviderContainer container,
  ) {
    debugPrint('[Riverpod] FAILED: ${_label(provider)} -> $error');
    // TODO: CrashReportingService.recordError(error, stackTrace) once
    // the service layer exists.
  }

  String _label(ProviderBase<Object?> provider) =>
      provider.name ?? provider.runtimeType.toString();
}
