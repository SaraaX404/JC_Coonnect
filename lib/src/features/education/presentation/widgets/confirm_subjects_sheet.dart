import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_notice.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_sheet_header.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_tag.dart';
import 'package:material_ui/material_ui.dart';

/// 8.4–8.5, 8.9 "Confirm your subjects". Can't be dismissed while saving;
/// a failed save keeps it open and offers Retry. Pops true once saved.
class ConfirmSubjectsSheet extends StatefulWidget {
  const ConfirmSubjectsSheet({
    super.key,
    required this.subjects,
    required this.grade,
    required this.onConfirm,
  });
  final List<api.EducationSubject> subjects;
  final String? grade;

  /// Saves and returns whether it worked.
  final Future<bool> Function() onConfirm;

  static Future<bool?> show(
    BuildContext context, {
    required List<api.EducationSubject> subjects,
    required String? grade,
    required Future<bool> Function() onConfirm,
  }) => showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => ConfirmSubjectsSheet(
      subjects: subjects,
      grade: grade,
      onConfirm: onConfirm,
    ),
  );

  @override
  State<ConfirmSubjectsSheet> createState() => _ConfirmSubjectsSheetState();
}

class _ConfirmSubjectsSheetState extends State<ConfirmSubjectsSheet> {
  bool _saving = false;

  Future<void> _confirm() async {
    setState(() => _saving = true);
    final saved = await widget.onConfirm();
    if (!mounted) return;
    if (saved) {
      Navigator.pop(context, true);
      return;
    }
    setState(() => _saving = false);
    showToast(
      context,
      context.l10n.educationSaveSubjectsError,
      kind: ToastKind.error,
      action: context.l10n.educationRetry,
      onAction: _confirm,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: !_saving,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EducationSheetHeader(title: l10n.educationConfirmTitle),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.educationConfirmMessage(
                      widget.subjects.length,
                      widget.grade ?? '',
                    ),
                    style: const TextStyle(fontSize: 13, color: JcColors.muted),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final s in widget.subjects)
                        EducationTag(
                          s.name,
                          icon: subjectIcon(s.code),
                          background: JcColors.tintBlue,
                          foreground: JcColors.primary,
                          bold: false,
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  EducationNotice(l10n.educationConfirmNote),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 48,
                    child: FilledButton.icon(
                      onPressed: _saving ? null : _confirm,
                      icon: _saving
                          ? const SizedBox.square(
                              dimension: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.check, size: 18),
                      label: Text(
                        _saving ? l10n.educationSaving : l10n.educationConfirm,
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: JcColors.primary,
                        disabledBackgroundColor: JcColors.primary,
                        disabledForegroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: _saving ? null : () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: JcColors.text,
                        side: const BorderSide(color: JcColors.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(l10n.educationGoBack),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
