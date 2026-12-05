import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The modal confirm sheets of "Join / cancel RSVP" (3.1, 3.3, 3.4, 4.6):
/// a title, an optional message, a filled primary button and a plain
/// secondary one. When [destructive], the secondary is the red action and
/// the safe choice stays primary.
class JcConfirmSheet extends StatelessWidget {
  const JcConfirmSheet({
    super.key,
    required this.title,
    required this.primary,
    required this.secondary,
    this.message,
    this.primaryIcon,
    this.destructive = false,
  });
  final String title;
  final String? message;
  final String primary;
  final IconData? primaryIcon;
  final String secondary;
  final bool destructive;

  /// True for the primary button, false for the secondary, null when
  /// dismissed.
  static Future<bool?> show(BuildContext context, JcConfirmSheet sheet) =>
      showModalBottomSheet<bool>(
        context: context,
        backgroundColor: Colors.white,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (_) => sheet,
      );

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const Divider(height: 24, color: JcColors.border),
          if (message != null) ...[
            Text(
              message!,
              style: const TextStyle(
                fontSize: 13,
                height: 1.5,
                color: JcColors.muted,
              ),
            ),
            const SizedBox(height: 16),
          ],
          SizedBox(
            height: 44,
            child: FilledButton.icon(
              onPressed: () => Navigator.pop(context, true),
              icon: primaryIcon == null ? null : Icon(primaryIcon, size: 18),
              label: Text(primary),
              style: FilledButton.styleFrom(
                backgroundColor: JcColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 44,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context, false),
              style: OutlinedButton.styleFrom(
                foregroundColor: destructive ? JcColors.error : JcColors.text,
                side: BorderSide(
                  color: destructive ? JcColors.border : Colors.transparent,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(secondary),
            ),
          ),
        ],
      ),
    ),
  );
}
