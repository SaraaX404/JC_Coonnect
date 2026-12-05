import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_sheet_header.dart';
import 'package:material_ui/material_ui.dart';

/// 6.8 "Report a comment" and 3.6 "Report a problem": pick a reason and
/// send. Pops the reason key.
class ReportSheet extends StatefulWidget {
  const ReportSheet({super.key, required this.title, required this.reasons});
  final String title;

  /// Reason keys for `educationReportReason`.
  final List<String> reasons;

  static Future<String?> show(
    BuildContext context, {
    required String title,
    required List<String> reasons,
  }) => showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => ReportSheet(title: title, reasons: reasons),
  );

  @override
  State<ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<ReportSheet> {
  String? _reason;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EducationSheetHeader(title: widget.title),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              l10n.educationReportMessage,
              style: const TextStyle(fontSize: 13, color: JcColors.muted),
            ),
          ),
          RadioGroup<String>(
            groupValue: _reason,
            onChanged: (value) => setState(() => _reason = value),
            child: Column(
              children: [
                for (final reason in widget.reasons)
                  RadioListTile<String>(
                    value: reason,
                    title: Text(
                      l10n.educationReportReason(reason),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 48,
              child: FilledButton(
                onPressed: _reason == null
                    ? null
                    : () => Navigator.pop(context, _reason),
                style: FilledButton.styleFrom(
                  backgroundColor: JcColors.error,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(l10n.educationReportSend),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
