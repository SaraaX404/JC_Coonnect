import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/core/widgets/jc_chip.dart';
import 'package:jc_connect_app/src/core/widgets/jc_comment_composer.dart';
import 'package:jc_connect_app/src/core/widgets/jc_confirm_sheet.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/core/widgets/jc_state_message.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_comment.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_notice.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/lesson_comment_card.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/option_sheet.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/report_sheet.dart';
import 'package:material_ui/material_ui.dart';

enum _Filter { all, questions, answered, mine }

enum _Option { delete, report }

/// A lesson's questions and comments (6.x), or one comment's replies
/// (6.3) when [parentId] is set.
class LessonCommentsScreen extends ConsumerStatefulWidget {
  const LessonCommentsScreen({super.key, required this.id, this.parentId});
  final String id;
  final String? parentId;

  @override
  ConsumerState<LessonCommentsScreen> createState() =>
      _LessonCommentsScreenState();
}

class _LessonCommentsScreenState extends ConsumerState<LessonCommentsScreen> {
  Lesson? _lesson;
  List<LessonComment> _comments = const [];
  ApiException? _error;
  var _filter = _Filter.all;
  bool _question = false;
  bool _blocked = false;

  /// The caller's comment while it posts (6.5) or after it failed (6.6).
  ({String body, bool failed})? _pending;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final repo = ref.read(educationRepositoryProvider);
    try {
      final lesson = await repo.lesson(widget.id);
      final comments = await repo.comments(widget.id);
      if (mounted) {
        setState(() {
          _lesson = lesson;
          _comments = comments;
          _error = null;
        });
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  LessonComment? get _parent => widget.parentId == null
      ? null
      : _comments.where((c) => c.id == widget.parentId).firstOrNull;

  Future<bool> _post(String body) async {
    setState(() {
      _pending = (body: body, failed: false);
      _blocked = false;
    });
    try {
      await ref
          .read(educationRepositoryProvider)
          .postComment(
            widget.id,
            body,
            question: _question,
            parentId: widget.parentId,
          );
      _pending = null;
      _question = false;
      await _load();
      return true;
    } on ApiException catch (e) {
      if (!mounted) return false;
      setState(() {
        if (e.code == 'comment_blocked') {
          _pending = null;
          _blocked = true;
        } else {
          _pending = (body: body, failed: true);
        }
      });
      return false;
    }
  }

  Future<void> _like(LessonComment comment) async {
    await ref.read(educationRepositoryProvider).like(widget.id, comment.id);
    await _load();
  }

  Future<void> _more(LessonComment comment) async {
    final l10n = context.l10n;
    final option = await OptionSheet.show<_Option>(
      context,
      title: l10n.educationCommentOptions,
      options: [
        if (comment.mine)
          (
            value: _Option.delete,
            icon: Icons.delete_outline,
            label: l10n.educationDeleteComment,
            danger: true,
          )
        else
          (
            value: _Option.report,
            icon: Icons.flag_outlined,
            label: l10n.educationReportComment,
            danger: true,
          ),
      ],
    );
    if (!mounted || option == null) return;
    final repo = ref.read(educationRepositoryProvider);
    if (option == _Option.delete) {
      final sure = await JcConfirmSheet.show(
        context,
        JcConfirmSheet(
          title: l10n.educationDeleteCommentTitle,
          message: l10n.educationDeleteCommentMessage,
          primary: l10n.educationKeepComment,
          secondary: l10n.educationDeleteComment,
          destructive: true,
        ),
      );
      // The destructive choice is the secondary button (false).
      if (sure != false) return;
      await repo.deleteComment(widget.id, comment.id);
      await _load();
      return;
    }
    if (!mounted) return;
    final reason = await ReportSheet.show(
      context,
      title: l10n.educationReportComment,
      reasons: const ['spam', 'offensive', 'bullying', 'other'],
    );
    if (reason == null) return;
    await repo.report(reason: reason);
    if (mounted) showToast(context, l10n.educationReported);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lesson = _lesson;
    return JcScaffold(
      title: widget.parentId == null
          ? l10n.educationQuestionsTitle
          : l10n.educationRepliesTitle,
      background: const ColoredBox(color: JcColors.canvas),
      child: _error != null
          ? JcStateMessage(
              icon: Icons.chat_bubble_outline,
              title: l10n.educationLessonMissing,
              message: _error!.message(l10n),
            )
          : lesson == null
          ? const Center(child: CircularProgressIndicator())
          : lesson.commentsOff
          ? JcStateMessage(
              icon: Icons.lock_outline,
              title: l10n.educationCommentsOffTitle,
              message: l10n.educationCommentsOff,
            )
          : Column(
              children: [
                Expanded(child: _list()),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_blocked) ...[
                          EducationNotice(l10n.educationBlocked, warning: true),
                          const SizedBox(height: 8),
                        ],
                        if (widget.parentId == null)
                          FilterChip(
                            label: Text(l10n.educationAskAsQuestion),
                            avatar: const Icon(Icons.help_outline, size: 16),
                            selected: _question,
                            showCheckmark: false,
                            selectedColor: JcColors.tintYellow,
                            onSelected: (value) =>
                                setState(() => _question = value),
                          ),
                        JcCommentComposer(
                          hint: widget.parentId == null
                              ? l10n.educationAskHint
                              : l10n.educationReplyHint,
                          onSend: _post,
                          sending: _pending?.failed == false,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _list() {
    final l10n = context.l10n;
    final parent = _parent;
    if (widget.parentId != null && parent == null) {
      return JcStateMessage(
        icon: Icons.chat_bubble_outline,
        title: l10n.educationCommentGone,
        message: l10n.educationCommentGoneMessage,
      );
    }
    final all = parent?.replies ?? _comments;
    final shown = parent != null
        ? all
        : all
              .where(
                (c) => switch (_filter) {
                  _Filter.all => true,
                  _Filter.questions => c.question,
                  _Filter.answered => c.answered,
                  _Filter.mine => c.mine,
                },
              )
              .toList();
    final pending = _pending;
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        if (parent == null)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final f in _Filter.values) ...[
                  JcChip(
                    label: l10n.educationCommentFilter(
                      f.name,
                      _count(f),
                    ),
                    selected: _filter == f,
                    onTap: () => setState(() => _filter = f),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          )
        else ...[
          LessonCommentCard(comment: parent, onLike: () => _like(parent)),
          const SizedBox(height: 12),
          Text(
            l10n.educationReplyCount(parent.replies.length),
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
        const SizedBox(height: 12),
        if (pending != null) ...[
          LessonCommentCard(
            comment: LessonComment(
              id: 'pending',
              author: '',
              grade: '',
              createdAt: DateTime.now(),
              body: pending.body,
              question: _question,
              mine: true,
            ),
            pending: !pending.failed,
            failed: pending.failed,
            onRetry: () => _post(pending.body),
          ),
          const SizedBox(height: 12),
        ],
        if (shown.isEmpty && pending == null)
          JcStateMessage(
            icon: Icons.chat_bubble_outline,
            title: parent == null
                ? l10n.educationCommentsEmptyTitle
                : l10n.educationRepliesEmptyTitle,
            message: l10n.educationCommentsEmptyMessage,
          ),
        for (final comment in shown) ...[
          LessonCommentCard(
            comment: comment,
            onLike: () => _like(comment),
            onMore: () => _more(comment),
            onReply: parent == null
                ? () => context
                      .push(
                        Routes.lessonReplies(widget.id, comment.id),
                      )
                      .then((_) => _load())
                : null,
            onReplies: parent == null
                ? () => context
                      .push(
                        Routes.lessonReplies(widget.id, comment.id),
                      )
                      .then((_) => _load())
                : null,
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  int _count(_Filter f) => _comments
      .where(
        (c) => switch (f) {
          _Filter.all => true,
          _Filter.questions => c.question,
          _Filter.answered => c.answered,
          _Filter.mine => c.mine,
        },
      )
      .length;
}
