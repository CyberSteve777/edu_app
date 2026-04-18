import 'package:edu_app_client/edu_app_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:edu_app_flutter/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../core/settings/app_settings_cubit.dart';
import '../features/auth/presentation/app_profile_cubit.dart';

class EduApp extends StatelessWidget {
  const EduApp({super.key, required this.router});

  final GoRouter router;

  static ThemeMode _themeModeFromProfile(AppUserProfile? profile, ThemeMode fallback) {
    final key = profile?.themePreference;
    if (key == null || key == 'system') return fallback;
    return switch (key) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => fallback,
    };
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppSettingsCubit, AppSettingsState>(
      builder: (context, settings) {
        return BlocBuilder<AppProfileCubit, AppUserProfile?>(
          builder: (context, profile) {
            final themeMode = profile != null
                ? _themeModeFromProfile(profile, settings.themeMode)
                : settings.themeMode;
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              title: 'Edu App',
              locale: settings.locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              themeMode: themeMode,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B3A68)),
                useMaterial3: true,
              ),
              darkTheme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: const Color(0xFF0B3A68),
                  brightness: Brightness.dark,
                ),
                useMaterial3: true,
              ),
              routerConfig: router,
            );
          },
        );
      },
    );
  }
}
