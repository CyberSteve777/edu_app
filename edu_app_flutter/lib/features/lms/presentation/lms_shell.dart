import 'dart:async';
import 'dart:convert';

import 'package:edu_app_client/edu_app_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:edu_app_flutter/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/settings/app_settings_cubit.dart';
import '../../../main.dart';
import '../../auth/presentation/app_profile_cubit.dart';
import '../../auth/user_display.dart';
import '../../../core/di/service_locator.dart';
import '../data/university_repository.dart';

const _kPendingInviteCode = 'edu_pending_invite_code';

class LmsShell extends StatefulWidget {
  const LmsShell({super.key, required this.child});

  final Widget child;

  @override
  State<LmsShell> createState() => _LmsShellState();
}

class _LmsShellState extends State<LmsShell> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await _tryClaimInvite(context);
      if (mounted) {
        context.read<AppProfileCubit>().refresh();
      }
    });
  }

  Future<void> _tryClaimInvite(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_kPendingInviteCode);
    if (code == null || code.isEmpty || !client.auth.isAuthenticated) return;
    try {
      await client.lms.claimInvite(code);
      await prefs.remove(_kPendingInviteCode);
      if (context.mounted) {
        await context.read<AppProfileCubit>().refresh();
      }
    } catch (_) {
      /* Claim may fail for returning users; ignore or log */
    }
  }

  int? _selectedIndex(String path, List<_NavItem> nav) {
    for (var i = 0; i < nav.length; i++) {
      if (path == nav[i].path) return i;
    }
    var best = -1;
    var bestLen = -1;
    for (var i = 0; i < nav.length; i++) {
      final p = nav[i].path;
      if (path.startsWith(p) && (path.length == p.length || path[p.length] == '/')) {
        if (p.length > bestLen) {
          bestLen = p.length;
          best = i;
        }
      }
    }
    return best < 0 ? null : best;
  }

  Future<void> _pickProfilePhoto(BuildContext context) async {
    final picker = ImagePicker();
    final x = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      maxHeight: 1200,
      imageQuality: 88,
    );
    if (x == null || !context.mounted) return;
    final bytes = await x.readAsBytes();
    if (bytes.length > 450000) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Изображение слишком большое')),
        );
      }
      return;
    }
    final b64 = base64Encode(bytes);
    final dataUrl = 'data:image/jpeg;base64,$b64';
    if (!context.mounted) return;
    await context.read<AppProfileCubit>().setAvatarBase64(dataUrl);
  }

  Future<void> _showAbout(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final repo = locator<UniversityRepository>();
    late final UserAboutInfo info;
    try {
      info = await repo.getUserAbout();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
      return;
    }
    if (!context.mounted) return;

    final fullNameParts = <String>[];
    for (final e in [info.surname, info.name, info.patronymic]) {
      if (e != null && e.trim().isNotEmpty) {
        fullNameParts.add(e.trim());
      }
    }
    final fullNameLine = fullNameParts.join(' ');

    await showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(l10n.aboutUser),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(fullNameLine),
                const SizedBox(height: 12),
                Text('${l10n.aboutStatus}: ${info.statusText ?? '—'}'),
                const SizedBox(height: 12),
                Text('${l10n.aboutCoursesStudying}:'),
                ...info.coursesAsStudent.map(
                  (c) => Text('• ${c.code} ${c.name}', style: Theme.of(ctx).textTheme.bodySmall),
                ),
                if (info.coursesAsStudent.isEmpty) Text('—', style: Theme.of(ctx).textTheme.bodySmall),
                const SizedBox(height: 12),
                Text('${l10n.aboutCoursesTeaching}:'),
                ...info.coursesAsTeacher.map(
                  (c) => Text('• ${c.code} ${c.name}', style: Theme.of(ctx).textTheme.bodySmall),
                ),
                if (info.coursesAsTeacher.isEmpty) Text('—', style: Theme.of(ctx).textTheme.bodySmall),
                const SizedBox(height: 12),
                Text('${l10n.aboutEmail}: ${info.accountEmail ?? '—'}'),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ],
        );
      },
    );
  }

  Future<void> _applyTheme(BuildContext context, String key) async {
    await context.read<AppProfileCubit>().setThemePreference(key);
    if (!context.mounted) return;
    final mode = switch (key) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
    await context.read<AppSettingsCubit>().setThemeMode(mode);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final path = GoRouterState.of(context).uri.path;
    final nav = [
      _NavItem(l10n.dashboard, '/dashboard', Icons.dashboard_outlined),
      _NavItem(l10n.courses, '/courses', Icons.menu_book_outlined),
    ];
    final selected = _selectedIndex(path, nav);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          BlocBuilder<AppProfileCubit, AppUserProfile?>(
            builder: (context, profile) {
              final label = shortUserLabel(profile);
              return BlocBuilder<AppSettingsCubit, AppSettingsState>(
                builder: (context, settings) {
                  return PopupMenuButton<String>(
                    tooltip: label.isEmpty ? l10n.aboutUser : label,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (label.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: Text(
                                label,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          profileAvatar(profile, radius: 18),
                        ],
                      ),
                    ),
                    itemBuilder: (ctx) => [
                      PopupMenuItem<String>(
                        enabled: false,
                        child: Text(
                          label.isEmpty ? l10n.appTitle : label,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem<String>(
                        enabled: false,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Material(
                          color: Colors.transparent,
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.pop(ctx);
                                  unawaited(_pickProfilePhoto(context));
                                },
                                child: profileAvatar(profile, radius: 22),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                profileInitials(profile),
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem<String>(
                        enabled: false,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Material(
                          color: Colors.transparent,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minWidth: 280),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(l10n.language, style: Theme.of(context).textTheme.labelLarge),
                                const SizedBox(height: 6),
                                SegmentedButton<String>(
                                  segments: [
                                    ButtonSegment(
                                      value: 'ru',
                                      label: Text('🇷🇺 ${l10n.langRussian}'),
                                    ),
                                    ButtonSegment(
                                      value: 'en',
                                      label: Text('🇬🇧 ${l10n.langEnglish}'),
                                    ),
                                  ],
                                  selected: {
                                    settings.locale.languageCode == 'en' ? 'en' : 'ru',
                                  },
                                  onSelectionChanged: (s) async {
                                    final code = s.first;
                                    await context.read<AppSettingsCubit>().setLocale(Locale(code));
                                  },
                                ),
                                const SizedBox(height: 12),
                                Text(l10n.theme, style: Theme.of(context).textTheme.labelLarge),
                                const SizedBox(height: 6),
                                SegmentedButton<int>(
                                  segments: [
                                    ButtonSegment(value: 0, label: Text(l10n.themeSystem)),
                                    ButtonSegment(value: 1, label: Text(l10n.themeLight)),
                                    ButtonSegment(value: 2, label: Text(l10n.themeDark)),
                                  ],
                                  selected: {
                                    switch (settings.themeMode) {
                                      ThemeMode.system => 0,
                                      ThemeMode.light => 1,
                                      ThemeMode.dark => 2,
                                    },
                                  },
                                  onSelectionChanged: (s) async {
                                    final i = s.first;
                                    final key = switch (i) {
                                      0 => 'system',
                                      1 => 'light',
                                      2 => 'dark',
                                      _ => 'system',
                                    };
                                    await _applyTheme(context, key);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem<String>(
                        value: 'about',
                        child: Text(l10n.aboutUser),
                      ),
                      PopupMenuItem<String>(
                        value: 'logout',
                        child: Text(l10n.signOut),
                      ),
                    ],
                    onSelected: (value) async {
                      switch (value) {
                        case 'about':
                          await _showAbout(context);
                          break;
                        case 'logout':
                          await client.auth.signOutDevice();
                          if (context.mounted) {
                            context.go('/login');
                          }
                          break;
                      }
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selected ?? 0,
            onDestinationSelected: (i) => context.go(nav[i].path),
            labelType: NavigationRailLabelType.all,
            destinations: nav
                .map(
                  (n) => NavigationRailDestination(
                    icon: Icon(n.icon),
                    label: Text(n.title),
                  ),
                )
                .toList(),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: Padding(padding: const EdgeInsets.all(16), child: widget.child)),
        ],
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.title, this.path, this.icon);
  final String title;
  final String path;
  final IconData icon;
}
