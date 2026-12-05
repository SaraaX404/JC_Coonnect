import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/core/widgets/jc_state_message.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/confirm_subjects_sheet.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_notice.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/subject_option_tile.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/subjects_saved_view.dart';
import 'package:material_ui/material_ui.dart';

/// Choosing subjects: the first time (8.x, confirm sheet, "You're all set")
/// or later from Settings › My subjects (10.x, pops true once saved).
class SubjectPickerScreen extends ConsumerStatefulWidget {
  const SubjectPickerScreen({super.key, this.firstTime = false});
  final bool firstTime;

  @override
  ConsumerState<SubjectPickerScreen> createState() =>
      _SubjectPickerScreenState();
}

class _SubjectPickerScreenState extends ConsumerState<SubjectPickerScreen> {
  final _search = TextEditingController();
  api.MyEducation? _data;
  ApiException? _error;
  Set<String> _initial = {};
  Set<String> _selected = {};
  bool _saving = false;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _search.addListener(() => setState(() {}));
    unawaited(_load());
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final data = await ref.read(educationRepositoryProvider).education();
      if (!mounted) return;
      setState(() {
        _data = data;
        _initial = data.selectedSubjectIds.toSet();
        _selected = {..._initial};
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  /// Subjects of the student's grade (all of them when not enrolled).
  List<api.EducationSubject> get _offered {
    final data = _data!;
    final grade = data.grade?.id;
    return data.subjects
        .where((s) => grade == null || s.gradeIds.contains(grade))
        .toList();
  }

  List<api.EducationSubject> get _chosen =>
      _offered.where((s) => _selected.contains(s.id)).toList();

  int get _changes =>
      _selected.difference(_initial).length +
      _initial.difference(_selected).length;

  /// Saves; on failure keeps the selection and offers Retry (8.9; the
  /// confirm sheet offers it the first time).
  Future<bool> _save() async {
    setState(() => _saving = true);
    try {
      await ref
          .read(educationRepositoryProvider)
          .saveSubjects(
            _chosen.map((s) => s.id).toList(),
          );
      return true;
    } on ApiException {
      if (mounted && !widget.firstTime) {
        showToast(
          context,
          context.l10n.educationSaveSubjectsError,
          kind: ToastKind.error,
          action: context.l10n.educationRetry,
          onAction: _update,
        );
      }
      return false;
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _confirm() async {
    final saved = await ConfirmSubjectsSheet.show(
      context,
      subjects: _chosen,
      grade: _data!.grade?.name,
      onConfirm: _save,
    );
    if (saved == true && mounted) setState(() => _saved = true);
  }

  Future<void> _update() async {
    if (await _save() && mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return JcScaffold(
      title: _saved
          ? l10n.educationTitle
          : widget.firstTime
          ? l10n.educationSelectSubjects
          : l10n.educationMySubjects,
      showBack: !_saved,
      background: const ColoredBox(color: JcColors.canvas),
      child: _saved
          ? SubjectsSavedView(
              count: _selected.length,
              onDone: () => Navigator.pop(context, true),
            )
          : _error != null
          ? JcStateMessage(
              icon: Icons.wifi_off,
              title: l10n.educationLoadErrorTitle,
              message: _error!.message(l10n),
              action: l10n.systemTryAgain,
              onAction: _load,
            )
          : _data == null
          ? const Center(child: CircularProgressIndicator())
          : _picker(),
    );
  }

  Widget _picker() {
    final l10n = context.l10n;
    final data = _data!;
    final query = _search.text.trim().toLowerCase();
    final list = _offered
        .where((s) => s.name.toLowerCase().contains(query))
        .toList();
    final added = _offered
        .where((s) => _selected.contains(s.id) && !_initial.contains(s.id))
        .map((s) => s.name)
        .join(', ');
    final removed = _offered
        .where((s) => !_selected.contains(s.id) && _initial.contains(s.id))
        .map((s) => s.name)
        .join(', ');
    final count = _selected.length;
    final changes = _changes;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
            children: [
              if (widget.firstTime) ...[
                if (data.grade case final grade?)
                  EducationNotice(
                    l10n.educationGradeFromProfile(grade.name),
                    icon: Icons.school_outlined,
                  ),
                const SizedBox(height: 12),
                Text(
                  l10n.educationPickerTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: JcColors.navyDark,
                  ),
                ),
                Text(
                  l10n.educationPickerMessage,
                  style: const TextStyle(fontSize: 14, color: JcColors.muted),
                ),
              ] else
                changes == 0
                    ? EducationNotice(
                        l10n.educationPickerRemoveWarning,
                        warning: true,
                      )
                    : EducationNotice(
                        l10n.educationPickerChanges(
                          added.isEmpty
                              ? 'removed'
                              : removed.isEmpty
                              ? 'added'
                              : 'both',
                          added,
                          removed,
                        ),
                      ),
              const SizedBox(height: 12),
              TextField(
                controller: _search,
                decoration: InputDecoration(
                  hintText: l10n.educationSearchSubjects,
                  prefixIcon: const Icon(Icons.search, size: 18),
                  suffixIcon: _search.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: l10n.educationClearSearch,
                          onPressed: _search.clear,
                          icon: const Icon(Icons.close, size: 16),
                        ),
                  isDense: true,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: JcColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: JcColors.border),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.educationSubjectsHeading,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: JcColors.navyDark,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: count == 0 ? null : JcColors.tintBlue,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      changes == 0
                          ? l10n.educationSelectedCount(count)
                          : l10n.educationSelectedChanges(count, changes),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: count == 0 ? JcColors.text : JcColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (final s in list) ...[
                SubjectOptionTile(
                  icon: subjectIcon(s.code),
                  name: s.name,
                  core: s.category == api.CategoryEnum.core,
                  selected: _selected.contains(s.id),
                  onTap: () => setState(
                    () => _selected.contains(s.id)
                        ? _selected.remove(s.id)
                        : _selected.add(s.id),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.firstTime
                      ? l10n.educationPickerFootnote(count)
                      : l10n.educationPickerChangesFootnote(changes),
                  style: const TextStyle(fontSize: 11, color: JcColors.muted),
                ),
                const SizedBox(height: 8),
                if (widget.firstTime)
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: count == 0 ? null : _confirm,
                      style: _filled,
                      child: Text(l10n.commonContinue),
                    ),
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context, false),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: JcColors.text,
                              backgroundColor: Colors.white,
                              side: const BorderSide(color: JcColors.border),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(l10n.commonCancel),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: FilledButton(
                            onPressed: changes == 0 || count == 0 || _saving
                                ? null
                                : _update,
                            style: _filled,
                            child: Text(l10n.commonSave),
                          ),
                        ),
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

final _filled = FilledButton.styleFrom(
  backgroundColor: JcColors.primary,
  disabledBackgroundColor: const Color(0xFF8CC2FF),
  disabledForegroundColor: Colors.white,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
);
