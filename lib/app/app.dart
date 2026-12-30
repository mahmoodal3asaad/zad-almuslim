import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/providers/app_settings_provider.dart';
import '../router/app_router.dart';
import '../theme/app_theme.dart';

class ZadAlmuslimApp extends ConsumerWidget {
  const ZadAlmuslimApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'زاد المسلم',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: AppTheme.light(settings.textScale),
      darkTheme: AppTheme.dark(settings.textScale),
      themeMode: settings.themeMode,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
