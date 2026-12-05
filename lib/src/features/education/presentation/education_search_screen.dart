import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_chip.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/core/widgets/jc_state_message.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/data/mock_education.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_filters.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_section_header.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/lesson_filter_sheet.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/lesson_row.dart';
import 'package:material_ui/material_ui.dart';

/// Search lessons (4.x): recent and suggested searches, results with type
/// chips, filters and the empty state. [openFilters] opens the filter sheet
/// first (the home screen's filter button).
class EducationSearchScreen extends ConsumerStatefulWidget {
  const EducationSearchScreen({super.key, this.openFilters = false});
  final bool openFilters;

  @override
  ConsumerState<EducationSearchScreen> createState() =>
      _EducationSearchScreenState();
}

class _EducationSearchScreenState extends ConsumerState<EducationSearchScreen> {
  final _field = TextEditingController();
  api.MyEducation? _data;
  List<Lesson> _lessons = const [];
  List<String> _recent = const [];
  ApiException? _error;
  var _filters = const LessonFilters();
  LessonKind? _kind;
  bool _allGrades = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final repo = ref.read(educationRepositoryProvider);
    try {
      final data = await repo.education();
      final lessons = await repo.lessons();
      final recent = await repo.recentSearches();
      if (!mounted) return;
      setState(() {
        _data = data;
        _lessons = lessons;
        _recent = recent;
      });
      if (widget.openFilters) await _openFilters();
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  String get _query => _field.text.trim().toLowerCase();

  Set<String> get _coreCodes => {
    for (final s in _data!.subjects)
      if (s.category == api.CategoryEnum.core) s.code,
  };

  /// Lessons of the student's subjects, or of every grade.
  List<Lesson> get _scope {
    final data = _data!;
    if (_allGrades) return _lessons;
    final ids = data.selectedSubjectIds.toSet();
    final codes = {
      for (final s in data.subjects)
        if (ids.contains(s.id)) s.code,
    };
    return _lessons.where((l) => codes.contains(l.subjectCode)).toList();
  }

  List<Lesson> _results(LessonFilters filters) {
    final q = _query;
    final core = _coreCodes;
    return _scope
        .where(
          (l) =>
              (q.isEmpty ||
                  l.title.toLowerCase().contains(q) ||
                  l.subject.toLowerCase().contains(q) ||
                  l.teacher.toLowerCase().contains(q)) &&
              filters.matches(l, core),
        )
        .toList();
  }

  Future<void> _search(String query) async {
    _field.text = query;
    setState(() => _kind = null);
    if (query.trim().isEmpty) return;
    await ref.read(educationRepositoryProvider).addRecentSearch(query.trim());
    final recent = await ref.read(educationRepositoryProvider).recentSearches();
    if (mounted) setState(() => _recent = recent);
  }

  Future<void> _removeRecent(String query) async {
    final repo = ref.read(educationRepositoryProvider);
    await repo.removeRecentSearch(query);
    final recent = await repo.recentSearches();
    if (mounted) setState(() => _recent = recent);
  }

  Future<void> _openFilters() async {
    final picked = await LessonFilterSheet.show(
      context,
      subjects: _data!.subjects,
      initial: _filters,
      countFor: (f) => _results(f).length,
    );
    if (picked != null && mounted) {
      setState(() {
        _filters = picked;
        _kind = null;
      });
    }
  }

  void _clear() => setState(() {
    _field.clear();
    _filters = const LessonFilters();
    _kind = null;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return JcScaffold(
      title: l10n.educationSearchTitle,
      background: const ColoredBox(color: JcColors.canvas),
      child: _error != null
          ? JcStateMessage(
              icon: Icons.wifi_off,
              title: l10n.educationLoadErrorTitle,
              message: _error!.message(l10n),
            )
          : _data == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _field,
                          autofocus: !widget.openFilters,
                          textInputAction: TextInputAction.search,
                          onChanged: (_) => setState(() => _kind = null),
                          onSubmitted: _search,
                          decoration: InputDecoration(
                            hintText: l10n.educationSearchHint,
                            prefixIcon: const Icon(Icons.search, size: 18),
                            suffixIcon: _field.text.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: l10n.educationClearSearch,
                                    onPressed: () =>
                                        setState(() => _field.clear()),
                                    icon: const Icon(Icons.close, size: 18),
                                  ),
                            filled: true,
                            fillColor: Colors.white,
                            isDense: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: JcColors.border,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Badge(
                        isLabelVisible: !_filters.isEmpty,
                        label: Text('${_filters.count}'),
                        child: IconButton(
                          tooltip: l10n.educationFilters,
                          onPressed: _openFilters,
                          icon: const Icon(Icons.tune, size: 20),
                          style: IconButton.styleFrom(
                            fixedSize: const Size(44, 44),
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(color: JcColors.border),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _query.isEmpty && _filters.isEmpty
                      ? _suggestions()
                      : _resultList(),
                ),
              ],
            ),
    );
  }

  Widget _suggestions() {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        if (_recent.isNotEmpty) ...[
          EducationSectionHeader(l10n.educationRecentSearches),
          for (final q in _recent)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: const Icon(Icons.history, size: 18),
              title: Text(q, style: const TextStyle(fontSize: 14)),
              trailing: IconButton(
                tooltip: l10n.educationRemoveSearch,
                onPressed: () => _removeRecent(q),
                icon: const Icon(Icons.close, size: 16),
              ),
              onTap: () => _search(q),
            ),
          const SizedBox(height: 16),
        ],
        EducationSectionHeader(l10n.educationSuggestedSearches),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final q in mockSuggestedSearches)
              JcChip(label: q, selected: false, onTap: () => _search(q)),
          ],
        ),
      ],
    );
  }

  Widget _resultList() {
    final l10n = context.l10n;
    final all = _results(_filters);
    final shown = _kind == null
        ? all
        : all.where((l) => l.kind == _kind).toList();
    final grade = _data!.grade?.name;
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _allGrades || grade == null
                    ? l10n.educationSearchingAll
                    : l10n.educationSearchingGrade(grade),
                style: const TextStyle(fontSize: 12, color: JcColors.muted),
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _allGrades = !_allGrades),
              child: Text(l10n.educationSearchScope('$_allGrades')),
            ),
          ],
        ),
        if (!_filters.isEmpty)
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.educationFiltersApplied(_filters.count),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextButton(
                onPressed: () =>
                    setState(() => _filters = const LessonFilters()),
                child: Text(l10n.educationClearAll),
              ),
            ],
          ),
        if (all.isEmpty)
          JcStateMessage(
            icon: Icons.search_off,
            title: l10n.educationNoResultsTitle,
            message: l10n.educationNoResultsMessage(_field.text.trim()),
            action: l10n.educationClearSearch,
            onAction: _clear,
          )
        else ...[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                JcChip(
                  label: l10n.educationAllCount(all.length),
                  selected: _kind == null,
                  onTap: () => setState(() => _kind = null),
                ),
                for (final k in LessonKind.values)
                  if (all.where((l) => l.kind == k).length case final n
                      when n > 0) ...[
                    const SizedBox(width: 8),
                    JcChip(
                      label: l10n.educationKindCount(k.name, n),
                      selected: _kind == k,
                      onTap: () => setState(() => _kind = k),
                    ),
                  ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          for (final lesson in shown) ...[
            LessonRow(
              kind: lesson.kind,
              title: lesson.title,
              meta: lessonMeta(context, lesson),
              progress: lesson.progress,
              onTap: () => context.push(Routes.lesson(lesson.id)),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ],
    );
  }
}
