import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'bootstrap.dart';
import 'core/di/provider_observers.dart';
import 'core/routing/app_router.dart';
import 'core/theme/theme_provider.dart';
import 'core/theme/vg_theme_v2.dart';

Future<void> main() async {
  await bootstrap();

  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      observers: [AppProviderObserver()],
      child: const VoltGuardApp(),
    ),
  );
}

class VoltGuardApp extends ConsumerWidget {
  const VoltGuardApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'VoltGuard',
      debugShowCheckedModeBanner: false,
      theme: VGThemeV2.lightTheme,
      darkTheme: VGThemeV2.darkTheme,
      themeMode: ref.watch(themeModeProvider),
      routerConfig: router,
    );
  }
}
