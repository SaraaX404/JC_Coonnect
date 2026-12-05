import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/core/utils/time_ago.dart';
import 'package:jc_connect_app/src/core/widgets/jc_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// A comment (2.4): author, member-type badge, age, body, likes, Reply and,
/// for the author, Delete. Callbacks left null hide their action.
class CommentTile extends StatelessWidget {
  const CommentTile({
    super.key,
    required this.comment,
    required this.onLike,
    this.onReply,
    this.onDelete,
  });
  final api.Comment comment;
  final VoidCallback? onLike;
  final VoidCallback? onReply;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final author = comment.author;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: JcColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          JcAvatar(
            first: author.firstName,
            last: author.lastName,
            url: author.avatarUrl,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        personName(author.firstName, author.lastName),
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: JcColors.track,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        l10n.eventMemberType(author.memberType),
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      timeAgo(context, comment.createdAt),
                      style: const TextStyle(
                        fontSize: 11,
                        color: JcColors.muted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  comment.body,
                  style: const TextStyle(fontSize: 13, height: 1.45),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    InkWell(
                      onTap: onLike,
                      child: Tooltip(
                        message: l10n.eventCommentLike,
                        child: Row(
                          children: [
                            Icon(
                              comment.myLike
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 15,
                              color: comment.myLike
                                  ? JcColors.error
                                  : JcColors.muted,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${comment.likeCount}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: JcColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (onReply != null)
                      _Action(label: l10n.eventCommentReply, onTap: onReply!),
                    if (onDelete != null && comment.isMine)
                      _Action(label: l10n.eventCommentDelete, onTap: onDelete!),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: onTap,
    style: TextButton.styleFrom(
      foregroundColor: JcColors.muted,
      minimumSize: const Size(0, 28),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      textStyle: const TextStyle(fontSize: 12),
    ),
    child: Text(label),
  );
}
