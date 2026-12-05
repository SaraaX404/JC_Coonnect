import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_chip.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_filters.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_sheet_header.dart';
import 'package:material_ui/material_ui.dart';

/// 4.4 search filters: subject, subject type, term, content type and
/// status. "Show N lessons" pops the filters; Reset clears them.
class LessonFilterSheet extends StatefulWidget {
  const LessonFilterSheet({
    super.key,
    required this.subjects,
    required this.initial,
    required this.countFor,
  });
  final List<api.EducationSubject> subjects;
  final LessonFilters initial;

  /// How many lessons the given filters would show.
  final int Function(LessonFilters filters) countFor;

  static Future<LessonFilters?> show(
    BuildContext context, {
    required List<api.EducationSubject> subjects,
    required LessonFilters initial,
    required int Function(LessonFilters filters) countFor,
  }) => showModalBottomSheet<LessonFilters>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => LessonFilterSheet(
      subjects: subjects,
      initial: initial,
      countFor: countFor,
    ),
  );

  @override
  State<LessonFilterSheet> createState() => _LessonFilterSheetState();
}

class _LessonFilterSheetState extends State<LessonFilterSheet> {
  late var _f = widget.initial;

  Set<T> _toggle<T>(Set<T> set, T value) =>
      set.contains(value) ? ({...set}..remove(value)) : {...set, value};

  LessonFilters _with({
    Set<String>? subjects,
    bool? core,
    bool clearCore = false,
    Set<int>? terms,
    Set<LessonKind>? kinds,
    Set<LessonStatus>? statuses,
  }) => LessonFilters(
    subjects: subjects ?? _f.subjects,
    core: clearCore ? null : core ?? _f.core,
    terms: terms ?? _f.terms,
    kinds: kinds ?? _f.kinds,
    statuses: statuses ?? _f.statuses,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final count = widget.countFor(_f);
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EducationSheetHeader(title: l10n.educationFilters),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              children: [
                _Group(
                  title: l10n.educationFilterSubject,
                  children: [
                    for (final s in widget.subjects)
                      JcChip(
                        label: s.name,
                        selected: _f.subjects.contains(s.code),
                        onTap: () => setState(
                          () => _f = _with(
                            subjects: _toggle(_f.subjects, s.code),
                          ),
                        ),
                      ),
                  ],
                ),
                _Group(
                  title: l10n.educationFilterSubjectType,
                  children: [
                    for (final core in [true, false])
                      JcChip(
                        label: l10n.educationSubjectType('$core'),
                        selected: _f.core == core,
                        onTap: () => setState(
                          () => _f = _f.core == core
                              ? _with(clearCore: true)
                              : _with(core: core),
                        ),
                      ),
                  ],
                ),
                _Group(
                  title: l10n.educationFilterTerm,
                  children: [
                    for (final t in [1, 2, 3])
                      JcChip(
                        label: l10n.educationTerm(t),
                        selected: _f.terms.contains(t),
                        onTap: () => setState(
                          () => _f = _with(terms: _toggle(_f.terms, t)),
                        ),
                      ),
                  ],
                ),
                _Group(
                  title: l10n.educationFilterContentType,
                  children: [
                    for (final k in LessonKind.values)
                      JcChip(
                        label: l10n.educationKind(k.name),
                        selected: _f.kinds.contains(k),
                        onTap: () => setState(
                          () => _f = _with(kinds: _toggle(_f.kinds, k)),
                        ),
                      ),
                  ],
                ),
                _Group(
                  title: l10n.educationFilterStatus,
                  children: [
                    for (final s in LessonStatus.values)
                      JcChip(
                        label: l10n.educationLessonStatus(s.name),
                        selected: _f.statuses.contains(s),
                        onTap: () => setState(
                          () => _f = _with(
                            statuses: _toggle(_f.statuses, s),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                TextButton(
                  onPressed: _f.isEmpty
                      ? null
                      : () => setState(() => _f = const LessonFilters()),
                  child: Text(l10n.educationReset),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: () => Navigator.pop(context, _f),
                      style: FilledButton.styleFrom(
                        backgroundColor: JcColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(l10n.educationShowLessons(count)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: JcColors.navyDark,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: children),
      ],
    ),
  );
}
