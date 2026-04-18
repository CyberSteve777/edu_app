import 'package:edu_app_client/edu_app_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:edu_app_flutter/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/service_locator.dart';
import '../../auth/presentation/app_profile_cubit.dart';
import '../data/university_repository.dart';

class CourseDetailPage extends StatefulWidget {
  const CourseDetailPage({super.key, required this.courseId});

  final int courseId;

  @override
  State<CourseDetailPage> createState() => _CourseDetailPageState();
}

class _CourseDetailPageState extends State<CourseDetailPage> with SingleTickerProviderStateMixin {
  late TabController _tabs;
  late Future<(CourseInfo?, List<LearningMaterial>, List<CourseQuiz>)> _future;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
    _future = _load();
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  void _reload() {
    setState(() {
      _future = _load();
    });
  }

  Future<(CourseInfo?, List<LearningMaterial>, List<CourseQuiz>)> _load() async {
    final repo = locator<UniversityRepository>();
    final course = await repo.getCourseById(widget.courseId);
    final materials = await repo.getLearningMaterials(widget.courseId);
    final quizzes = await repo.getCourseQuizzes(widget.courseId);
    return (course, materials, quizzes);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return FutureBuilder<(CourseInfo?, List<LearningMaterial>, List<CourseQuiz>)>(
      future: _future,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          if (snapshot.hasError) {
            return Center(child: Text(l10n.loadError(snapshot.error.toString())));
          }
          return const Center(child: CircularProgressIndicator());
        }
        final course = snapshot.data!.$1;
        final materials = snapshot.data!.$2;
        final quizzes = snapshot.data!.$3;
        if (course == null) {
          return Center(child: Text(l10n.loadError('course')));
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton.icon(
              onPressed: () => context.go('/courses'),
              icon: const Icon(Icons.arrow_back),
              label: Text(l10n.backToCourses),
            ),
            Text(course.name, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('${course.code} • ${course.teacher}'),
            const SizedBox(height: 8),
            BlocBuilder<AppProfileCubit, AppUserProfile?>(
              builder: (context, _) {
                final canEdit = context.read<AppProfileCubit>().canEditCourses;
                if (!canEdit) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(l10n.teacherEditHint, style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                );
              },
            ),
            TabBar(
              controller: _tabs,
              tabs: [
                Tab(text: l10n.materials),
                Tab(text: l10n.quizzes),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabs,
                children: [
                  _MaterialsTab(
                    courseId: widget.courseId,
                    items: materials,
                    onChanged: () async => _reload(),
                  ),
                  _QuizzesTab(
                    courseId: widget.courseId,
                    items: quizzes,
                    onChanged: () async => _reload(),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MaterialsTab extends StatelessWidget {
  const _MaterialsTab({
    required this.courseId,
    required this.items,
    required this.onChanged,
  });

  final int courseId;
  final List<LearningMaterial> items;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final repo = locator<UniversityRepository>();
    final canEdit = context.watch<AppProfileCubit>().canEditCourses;

    return ListView(
      padding: const EdgeInsets.only(top: 12),
      children: [
        if (canEdit)
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              onPressed: () async {
                await _editMaterialDialog(
                  context,
                  LearningMaterial(
                    courseId: courseId,
                    title: '',
                    body: '',
                    sortIndex: items.length,
                  ),
                  repo,
                );
                await onChanged();
              },
              icon: const Icon(Icons.add),
              label: Text(l10n.addMaterial),
            ),
          ),
        ...items.map(
          (m) => Card(
            child: ListTile(
              title: Text(m.title),
              subtitle: Text(m.body, maxLines: 4, overflow: TextOverflow.ellipsis),
              isThreeLine: true,
              trailing: canEdit
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () async {
                            await _editMaterialDialog(context, m, repo);
                            await onChanged();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () async {
                            final id = m.id;
                            if (id != null) {
                              await repo.deleteLearningMaterial(id);
                              await onChanged();
                            }
                          },
                        ),
                      ],
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}

class _QuizzesTab extends StatelessWidget {
  const _QuizzesTab({
    required this.courseId,
    required this.items,
    required this.onChanged,
  });

  final int courseId;
  final List<CourseQuiz> items;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final repo = locator<UniversityRepository>();
    final canEdit = context.watch<AppProfileCubit>().canEditCourses;

    return ListView(
      padding: const EdgeInsets.only(top: 12),
      children: [
        if (canEdit)
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              onPressed: () async {
                await _editQuizDialog(
                  context,
                  CourseQuiz(
                    courseId: courseId,
                    title: '',
                    description: '',
                    body: '',
                    sortIndex: items.length,
                  ),
                  repo,
                );
                await onChanged();
              },
              icon: const Icon(Icons.add),
              label: Text(l10n.addQuiz),
            ),
          ),
        ...items.map(
          (q) => Card(
            child: ExpansionTile(
              title: Text(q.title),
              subtitle: Text(q.description),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SelectableText(q.body),
                  ),
                ),
                if (canEdit)
                  OverflowBar(
                    alignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () async {
                          await _editQuizDialog(context, q, repo);
                          await onChanged();
                        },
                        child: Text(l10n.edit),
                      ),
                      TextButton(
                        onPressed: () async {
                          final id = q.id;
                          if (id != null) {
                            await repo.deleteCourseQuiz(id);
                            await onChanged();
                          }
                        },
                        child: Text(l10n.delete),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Future<void> _editMaterialDialog(
  BuildContext context,
  LearningMaterial initial,
  UniversityRepository repo,
) async {
  final l10n = AppLocalizations.of(context);
  final titleCtrl = TextEditingController(text: initial.title);
  final bodyCtrl = TextEditingController(text: initial.body);

  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(initial.id == null ? l10n.addMaterial : l10n.edit),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: InputDecoration(labelText: l10n.titleLabel)),
            TextField(
              controller: bodyCtrl,
              decoration: InputDecoration(labelText: l10n.bodyLabel),
              minLines: 4,
              maxLines: 12,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.save)),
      ],
    ),
  );

  if (ok != true || !context.mounted) return;

  try {
    await repo.saveLearningMaterial(
      LearningMaterial(
        id: initial.id,
        courseId: initial.courseId,
        title: titleCtrl.text.trim(),
        body: bodyCtrl.text.trim(),
        sortIndex: initial.sortIndex,
      ),
    );
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          e.toString().contains('teacher_only') ? l10n.teacherOnly : '$e',
        ),
      ),
    );
  }
}

Future<void> _editQuizDialog(
  BuildContext context,
  CourseQuiz initial,
  UniversityRepository repo,
) async {
  final l10n = AppLocalizations.of(context);
  final titleCtrl = TextEditingController(text: initial.title);
  final descCtrl = TextEditingController(text: initial.description);
  final bodyCtrl = TextEditingController(text: initial.body);

  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(initial.id == null ? l10n.addQuiz : l10n.edit),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: InputDecoration(labelText: l10n.titleLabel)),
            TextField(controller: descCtrl, decoration: InputDecoration(labelText: l10n.descriptionLabel)),
            TextField(
              controller: bodyCtrl,
              decoration: InputDecoration(labelText: l10n.bodyLabel),
              minLines: 4,
              maxLines: 12,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.save)),
      ],
    ),
  );

  if (ok != true || !context.mounted) return;

  try {
    await repo.saveCourseQuiz(
      CourseQuiz(
        id: initial.id,
        courseId: initial.courseId,
        title: titleCtrl.text.trim(),
        description: descCtrl.text.trim(),
        body: bodyCtrl.text.trim(),
        sortIndex: initial.sortIndex,
      ),
    );
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          e.toString().contains('teacher_only') ? l10n.teacherOnly : '$e',
        ),
      ),
    );
  }
}
