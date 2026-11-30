import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/network/api_page.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/features/events/data/events_repository.dart';
import 'package:jc_connect_app/src/features/events/presentation/comment_actions.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/comment_composer.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/comment_tile.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_chip.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_state_message.dart';
import 'package:material_ui/material_ui.dart';

/// Every comment of an event, newest first or "Top", with replies one level
/// deep and the composer pinned at the bottom.
class EventCommentsScreen extends ConsumerStatefulWidget {
  const EventCommentsScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<EventCommentsScreen> createState() =>
      _EventCommentsScreenState();
}

class _EventCommentsScreenState extends ConsumerState<EventCommentsScreen> {
  bool _top = false;
  bool _sending = false;
  api.Comment? _replyTo;

  /// Replies of the comments the user expanded, by parent id.
  final _replies = <String, List<api.Comment>>{};
  late final _list = PagedItems<api.Comment>(
    (cursor) => _events.comments(widget.id, cursor: cursor, top: _top),
    idOf: (c) => c.id,
  );

  EventsRepository get _events => ref.read(eventsRepositoryProvider);

  @override
  void initState() {
    super.initState();
    _list.addListener(_changed);
    unawaited(_list.reload());
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _list
      ..removeListener(_changed)
      ..dispose();
    super.dispose();
  }

  void _sort({required bool top}) {
    if (top == _top) return;
    setState(() {
      _top = top;
      _replies.clear();
    });
    unawaited(_list.reload());
  }

  Future<void> _toggleReplies(api.Comment comment) async {
    if (_replies.remove(comment.id) != null) return setState(() {});
    try {
      final page = await _events.comments(
        widget.id,
        parentId: comment.id,
        size: 200,
      );
      if (mounted) setState(() => _replies[comment.id] = page.items);
    } on ApiException catch (e) {
      if (mounted) {
        showToast(
          context,
          eventErrorMessage(context, e),
          kind: ToastKind.error,
        );
      }
    }
  }

  Future<bool> _post(String body) async {
    setState(() => _sending = true);
    final parent = _replyTo;
    final comment = await postComment(
      context,
      _events,
      eventId: widget.id,
      body: body,
      parentId: parent?.id,
    );
    if (!mounted) return false;
    setState(() {
      _sending = false;
      if (comment == null) return;
      _replyTo = null;
      if (parent == null) {
        _list.insertFirst(comment);
      } else {
        _replies[parent.id] = [...?_replies[parent.id], comment];
        _list.replace(parent.copyWith(replyCount: parent.replyCount + 1));
      }
    });
    return comment != null;
  }

  /// Swaps [comment] wherever it shows: top level or among replies.
  void _replace(api.Comment comment) => setState(() {
    if (comment.parentId == null) {
      _list.replace(comment);
    } else {
      _replies.updateAll(
        (_, replies) => [
          for (final r in replies) r.id == comment.id ? comment : r,
        ],
      );
    }
  });

  Future<void> _delete(api.Comment comment) async {
    if (!await deleteComment(
      context,
      _events,
      eventId: widget.id,
      comment: comment,
    )) {
      return;
    }
    if (!mounted) return;
    setState(() {
      if (comment.parentId == null) {
        _list.remove(comment);
        _replies.remove(comment.id);
      } else {
        _replies[comment.parentId!]?.removeWhere((r) => r.id == comment.id);
      }
    });
  }

  Widget _tile(api.Comment comment) => CommentTile(
    comment: comment,
    onLike: () => toggleCommentLike(
      context,
      _events,
      eventId: widget.id,
      comment: comment,
      apply: _replace,
    ),
    // Replies go one level deep: replying to a reply answers its parent.
    onReply: () => setState(
      () => _replyTo = comment.parentId == null
          ? comment
          : _list.items.firstWhere(
              (c) => c.id == comment.parentId,
              orElse: () => comment,
            ),
    ),
    onDelete: () => _delete(comment),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final Widget body;
    if (_list.error != null && _list.items.isEmpty) {
      body = EventStateMessage(
        icon: Icons.wifi_off_rounded,
        title: l10n.systemServerErrorTitle,
        message: _list.error!.message(l10n),
        action: l10n.systemTryAgain,
        onAction: () => unawaited(_list.reload()),
      );
    } else if (!_list.loaded) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_list.items.isEmpty) {
      body = EventStateMessage(
        icon: Icons.chat_bubble_outline,
        title: l10n.eventCommentsEmptyTitle,
        message: l10n.eventCommentsEmptyMessage,
      );
    } else {
      body = NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n.metrics.extentAfter < 300) unawaited(_list.loadMore());
          return false;
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
          children: [
            for (final comment in _list.items) ...[
              _tile(comment),
              if (comment.replyCount > 0)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () => _toggleReplies(comment),
                    child: Text(
                      _replies.containsKey(comment.id)
                          ? l10n.eventCommentHideReplies
                          : l10n.eventCommentReplies(comment.replyCount),
                    ),
                  ),
                ),
              for (final reply in _replies[comment.id] ?? const <api.Comment>[])
                Padding(
                  padding: const EdgeInsets.only(left: 32, bottom: 8),
                  child: _tile(reply),
                ),
              const SizedBox(height: 10),
            ],
            if (_list.loading)
              const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ],
        ),
      );
    }
    return JcScaffold(
      title: l10n.eventDetailComments,
      background: const ColoredBox(color: JcColors.canvas),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: Row(
              children: [
                EventChip(
                  label: l10n.eventCommentsNewest,
                  selected: !_top,
                  onTap: () => _sort(top: false),
                ),
                const SizedBox(width: 8),
                EventChip(
                  label: l10n.eventCommentsTop,
                  selected: _top,
                  onTap: () => _sort(top: true),
                ),
              ],
            ),
          ),
          Expanded(child: body),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: JcColors.border)),
            ),
            child: CommentComposer(
              onSend: _post,
              sending: _sending,
              replyingTo: _replyTo == null
                  ? null
                  : personName(
                      _replyTo!.author.firstName,
                      _replyTo!.author.lastName,
                    ),
              onCancelReply: () => setState(() => _replyTo = null),
            ),
          ),
        ],
      ),
    );
  }
}
