import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:material_ui/material_ui.dart';

/// 1.5: a future term is visible but locked until it opens.
class TermClosedCard extends StatelessWidget {
  const TermClosedCard({
    super.key,
    required this.term,
    required this.opens,
    this.onPrevious,
  });
  final int term;
  final DateTime opens;

  /// "Go to Term 2"; null for Term 1.
  final VoidCallback? onPrevious;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: JcColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: JcColors.track,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.lock_outline, size: 18),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.educationTermNotStarted(term),
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.educationTermNotStartedMessage(longDate(context, opens), term),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: JcColors.muted),
          ),
          if (onPrevious != null) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: onPrevious,
                style: OutlinedButton.styleFrom(
                  foregroundColor: JcColors.text,
                  side: const BorderSide(color: JcColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(l10n.educationGoToTerm(term - 1)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
