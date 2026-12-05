import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// "Add a comment…" with a send button (events 2.5, lesson comments 6.x): 1–500 characters, Send
/// disabled while empty or [sending]. [replyingTo] shows above the field
/// with a way to drop it ([onCancelReply]).
class JcCommentComposer extends StatefulWidget {
  const JcCommentComposer({
    super.key,
    required this.onSend,
    this.sending = false,
    this.replyingTo,
    this.onCancelReply,
    this.hint,
  });

  /// Returns whether the comment was posted (the field clears then).
  final Future<bool> Function(String body) onSend;
  final bool sending;
  final String? replyingTo;
  final VoidCallback? onCancelReply;

  /// Defaults to "Add a comment…".
  final String? hint;

  static const maxLength = 500;

  @override
  State<JcCommentComposer> createState() => _JcCommentComposerState();
}

class _JcCommentComposerState extends State<JcCommentComposer> {
  final _field = TextEditingController();

  @override
  void initState() {
    super.initState();
    _field.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (await widget.onSend(_field.text.trim()) && mounted) _field.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canSend = _field.text.trim().isNotEmpty && !widget.sending;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.replyingTo != null)
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.eventCommentReplyingTo(widget.replyingTo!),
                  style: const TextStyle(fontSize: 12, color: JcColors.muted),
                ),
              ),
              IconButton(
                tooltip: l10n.commonClose,
                onPressed: widget.onCancelReply,
                icon: const Icon(Icons.close, size: 16),
              ),
            ],
          ),
        Row(
          children: [
            const CircleAvatar(
              radius: 16,
              backgroundColor: JcColors.tintBlue,
              child: Icon(Icons.person, size: 18, color: JcColors.navy),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                key: const ValueKey('comment-input'),
                controller: _field,
                minLines: 1,
                maxLines: 4,
                maxLength: JcCommentComposer.maxLength,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: widget.hint ?? l10n.eventDetailAddComment,
                  counterText: '',
                  isDense: true,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: JcColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: JcColors.border),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              tooltip: l10n.eventCommentSend,
              onPressed: canSend ? _send : null,
              icon: const Icon(Icons.send_outlined, size: 18),
              style: IconButton.styleFrom(
                backgroundColor: JcColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
