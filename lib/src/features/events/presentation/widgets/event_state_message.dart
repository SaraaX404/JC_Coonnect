import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The centred empty / no results / error states (1.4, 1.9, 2.7, 4.4): an
/// icon in a soft circle, a title, a message and an optional action.
class EventStateMessage extends StatelessWidget {
  const EventStateMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
    this.actionIcon,
    this.onAction,
    this.filledAction = true,
  });
  final IconData icon;
  final String title;
  final String message;
  final String? action;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  /// "Try again" is filled; "Clear search" is a white outlined button.
  final bool filledAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(32, 48, 32, 32),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: const BoxDecoration(
            color: JcColors.tintBlue,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 28, color: JcColors.text),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            height: 1.45,
            color: JcColors.muted,
          ),
        ),
        if (action != null && onAction != null) ...[
          const SizedBox(height: 24),
          if (filledAction)
            FilledButton.icon(
              onPressed: onAction,
              icon: actionIcon == null ? null : Icon(actionIcon, size: 18),
              label: Text(action!),
              style: FilledButton.styleFrom(
                backgroundColor: JcColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            )
          else
            OutlinedButton(
              onPressed: onAction,
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: JcColors.text,
                side: const BorderSide(color: JcColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(action!),
            ),
        ],
      ],
    ),
  );
}
