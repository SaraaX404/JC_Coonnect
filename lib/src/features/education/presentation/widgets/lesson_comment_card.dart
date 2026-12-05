import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/utils/time_ago.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_comment.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_tag.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "Lesson Comment" (5.2, 6.1): who and when, a Question or
/// "Answered by teacher" tag, the text, the teacher's answer, then like,
/// Reply and the reply count.
class LessonCommentCard extends StatelessWidget {
  const LessonCommentCard({
    super.key,
    required this.comment,
    this.onLike,
    this.onReply,
    this.onReplies,
    this.onMore,
    this.pending = false,
    this.failed = false,
    this.onRetry,
  });
  final LessonComment comment;
  final VoidCallback? onLike;
  final VoidCallback? onReply;
  final VoidCallback? onReplies;
  final VoidCallback? onMore;

  /// Posting (6.5) and failed (6.6) states of the caller's own comment.
  final bool pending;
  final bool failed;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const muted = TextStyle(fontSize: 12, color: JcColors.muted);
    final answer = comment.answer;
    return Opacity(
      opacity: pending ? .6 : 1,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: failed ? JcColors.error : JcColors.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: JcColors.navy,
                  child: Text(
                    initialsOf(
                      comment.mine ? l10n.educationYou : comment.author,
                    ),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: JcColors.softBlue,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              comment.mine ? l10n.educationYou : comment.author,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          if (comment.grade.isNotEmpty) ...[
                            const SizedBox(width: 6),
                            EducationTag(comment.grade),
                          ],
                        ],
                      ),
                      Text(
                        pending
                            ? l10n.educationPosting
                            : timeAgo(context, comment.createdAt),
                        style: muted,
                      ),
                    ],
                  ),
                ),
                if (onMore != null)
                  IconButton(
                    tooltip: l10n.educationMoreOptions,
                    onPressed: onMore,
                    icon: const Icon(Icons.more_vert, size: 18),
                  ),
              ],
            ),
            if (answer != null) ...[
              const SizedBox(height: 8),
              EducationTag(
                l10n.educationAnsweredByTeacher,
                icon: Icons.verified_outlined,
                background: JcColors.tintGreen,
                foreground: JcColors.greenDark,
                bold: false,
              ),
            ] else if (comment.question) ...[
              const SizedBox(height: 8),
              EducationTag(
                l10n.educationQuestion,
                icon: Icons.help_outline,
                background: JcColors.tintYellow,
                foreground: JcColors.amberDark,
                bold: false,
              ),
            ],
            const SizedBox(height: 8),
            Text(comment.body, style: const TextStyle(fontSize: 14)),
            if (answer != null) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: JcColors.tintBlue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Icon(
                          Icons.verified_outlined,
                          size: 14,
                          color: JcColors.primary,
                        ),
                        Text(
                          answer.teacher,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: JcColors.navyDark,
                          ),
                        ),
                        EducationTag(
                          l10n.educationTeacher,
                          background: JcColors.softBlue,
                          foreground: JcColors.primary,
                        ),
                        Text(timeAgo(context, answer.createdAt), style: muted),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(answer.body, style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 8),
            if (failed)
              Row(
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 14,
                    color: JcColors.error,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      l10n.educationPostFailed,
                      style: const TextStyle(
                        fontSize: 12,
                        color: JcColors.error,
                      ),
                    ),
                  ),
                  if (onRetry != null)
                    TextButton(
                      onPressed: onRetry,
                      child: Text(l10n.educationRetry),
                    ),
                ],
              )
            else if (!pending)
              Row(
                children: [
                  InkWell(
                    onTap: onLike,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            comment.liked
                                ? Icons.favorite
                                : Icons.favorite_border,
                            size: 14,
                            color: comment.liked
                                ? JcColors.error
                                : JcColors.muted,
                            semanticLabel: l10n.educationLike,
                          ),
                          const SizedBox(width: 4),
                          Text('${comment.likes}', style: muted),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  if (onReply != null)
                    InkWell(
                      onTap: onReply,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          l10n.educationReply,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: JcColors.primary,
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(width: 16),
                  if (comment.replies.isNotEmpty ||
                      comment.question && !comment.answered)
                    InkWell(
                      onTap: onReplies,
                      child: Text(
                        comment.question
                            ? l10n.educationAnswerCount(comment.replies.length)
                            : l10n.educationReplyCount(comment.replies.length),
                        style: muted,
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
