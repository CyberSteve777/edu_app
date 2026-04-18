import 'package:edu_app_client/edu_app_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:edu_app_flutter/l10n/app_localizations.dart';

import '../../../core/di/service_locator.dart';
import '../../auth/presentation/app_profile_cubit.dart';
import '../../auth/user_display.dart';
import '../data/university_repository.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final repo = locator<UniversityRepository>();

    return BlocBuilder<AppProfileCubit, AppUserProfile?>(
      builder: (context, profile) {
        return FutureBuilder<(StudentProfile?, List<CourseInfo>, UserAboutInfo)>(
          future: () async {
            final s = await repo.getStudentProfile();
            final c = await repo.getCourses();
            final a = await repo.getUserAbout();
            return (s, c, a);
          }(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              if (snapshot.hasError) {
                return Center(child: Text(l10n.loadError(snapshot.error.toString())));
              }
              return const Center(child: CircularProgressIndicator());
            }
            final student = snapshot.data!.$1;
            final courses = snapshot.data!.$2;
            final about = snapshot.data!.$3;
            final welcome = welcomeFirstName(profile);
            final studentParts = student == null
                ? <String>[]
                : student.fio.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
            final fromStudent = studentParts.isEmpty ? '' : studentParts.first;
            final displayName =
                welcome.isNotEmpty ? welcome : (fromStudent.isNotEmpty ? fromStudent : l10n.appTitle);
            final roleLine = profile?.role.trim();

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  l10n.welcomeUser(displayName),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                if (student != null)
                  Text(l10n.programGroup(student.program, student.groupName))
                else ...[
                  if ((about.statusText ?? '').trim().isNotEmpty)
                    Text(about.statusText!.trim())
                  else if (roleLine != null && roleLine.isNotEmpty)
                    Text(_roleLabel(l10n, roleLine)),
                ],
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    if (student != null) ...[
                      _stat(context, l10n.avgGrade, '${student.avgGrade5}/5', Icons.stars_outlined),
                      _stat(context, l10n.courseYear, '${student.courseYear}', Icons.school_outlined),
                    ],
                    _stat(context, l10n.courseCount, '${courses.length}', Icons.menu_book_outlined),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  static String _roleLabel(AppLocalizations l10n, String role) {
    return switch (role) {
      'teacher' => l10n.roleTeacher,
      'admin' => l10n.roleAdmin,
      _ => l10n.roleStudent,
    };
  }

  Widget _stat(BuildContext context, String title, String value, IconData icon) {
    return SizedBox(
      width: 220,
      child: Card(
        child: ListTile(
          leading: Icon(icon),
          title: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          subtitle: Text(title),
        ),
      ),
    );
  }
}
