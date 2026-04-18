import 'package:cached_network_image/cached_network_image.dart';
import 'package:edu_app_client/edu_app_client.dart';
import 'package:flutter/material.dart';
import 'package:edu_app_flutter/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/service_locator.dart';
import '../data/university_repository.dart';

class CoursesListPage extends StatelessWidget {
  const CoursesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final repo = locator<UniversityRepository>();

    return FutureBuilder<List<CourseInfo>>(
      future: repo.getCourses(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          if (snapshot.hasError) {
            return Center(child: Text(l10n.loadError(snapshot.error.toString())));
          }
          return const Center(child: CircularProgressIndicator());
        }
        final courses = snapshot.data!;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.coursesTitle, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            ...courses.map((c) => _CourseTile(course: c)),
          ],
        );
      },
    );
  }
}

class _CourseTile extends StatelessWidget {
  const _CourseTile({required this.course});

  final CourseInfo course;

  @override
  Widget build(BuildContext context) {
    final id = course.id;
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: id == null ? null : () => context.push('/courses/$id'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: course.imageUrl,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(course.code, style: const TextStyle(color: Colors.blueGrey)),
                  Text(course.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(course.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Text('${course.teacher} • ${course.schedule}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
