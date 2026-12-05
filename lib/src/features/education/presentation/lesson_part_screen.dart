import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/core/widgets/jc_state_message.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/data/mock_education.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/audio_player_card.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/auto_complete_chip.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/document_viewer.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_notice.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/images_viewer.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/lesson_row.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/resume_sheet.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/video_player_box.dart';
import 'package:material_ui/material_ui.dart';

/// One part of a lesson (5.3–5.8, 5.11, 5.12). Completion is automatic:
/// video and audio at 90% played, an article at 90% read, images and
/// documents once the last one is seen. Progress is kept when leaving.
const _speeds = [.75, 1.0, 1.25, 1.5, 2.0];

class LessonPartScreen extends ConsumerStatefulWidget {
  const LessonPartScreen({super.key, required this.id, required this.index});
  final String id;
  final int index;

  /// shortcut: media is simulated (no player package yet); playback runs at
  /// 20× so a demo part completes in under a minute.
  static const tick = Duration(milliseconds: 250);
  static const tickAdvance = Duration(seconds: 5);

  @override
  ConsumerState<LessonPartScreen> createState() => _LessonPartScreenState();
}

class _LessonPartScreenState extends ConsumerState<LessonPartScreen> {
  late final EducationRepository _repo;
  final _article = ScrollController();
  Lesson? _lesson;
  ApiException? _error;
  double _progress = 0;
  Timer? _timer;
  double _speed = 1;
  int _index = 0;
  bool _bigText = false;
  bool _completing = false;

  LessonPart get _part => _lesson!.parts[widget.index];
  Duration get _length => Duration(minutes: _part.length);

  @override
  void initState() {
    super.initState();
    _repo = ref.read(educationRepositoryProvider);
    _article.addListener(_onScroll);
    unawaited(_load());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _article.dispose();
    // Keep where the student stopped (5.12).
    if (_lesson != null && !_part.done && _progress > 0) {
      unawaited(_repo.setPartProgress(widget.id, _part.id, _progress));
    }
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final lesson = await _repo.lesson(widget.id);
      if (!mounted) return;
      if (widget.index >= lesson.parts.length) {
        setState(() => _error = const ApiException(404, 'not_found'));
        return;
      }
      final part = lesson.parts[widget.index];
      setState(() {
        _lesson = lesson;
        _progress = part.progress;
        _index =
            part.kind == LessonKind.images || part.kind == LessonKind.document
            ? (part.progress * part.length).round().clamp(1, part.length) - 1
            : 0;
      });
      if (part.started &&
          (part.kind == LessonKind.video || part.kind == LessonKind.audio)) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _askResume());
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _askResume() async {
    final resume = await ResumeSheet.show(
      context,
      title: _part.title,
      at: clock(_length * _progress),
      length: clock(_length),
    );
    if (resume == false && mounted) setState(() => _progress = 0);
  }

  void _toggle() {
    if (_timer != null) {
      _pause();
      return;
    }
    if (_progress >= 1) _progress = 0;
    _timer = Timer.periodic(LessonPartScreen.tick, (_) {
      final step =
          LessonPartScreen.tickAdvance.inMilliseconds *
          _speed /
          _length.inMilliseconds;
      _advance((_progress + step).clamp(0, 1).toDouble());
    });
    setState(() {});
  }

  void _pause() {
    _timer?.cancel();
    _timer = null;
    if (mounted) setState(() {});
  }

  void _onScroll() {
    final max = _article.position.maxScrollExtent;
    if (max > 0) _advance((_article.offset / max).clamp(0, 1).toDouble());
  }

  /// Images and documents: [index] was seen.
  void _seen(int index) {
    setState(() => _index = index);
    final seen = (index + 1) / _part.length;
    if (seen > _progress) _advance(seen);
  }

  void _advance(double value) {
    if (_part.done) {
      setState(() => _progress = value);
      return;
    }
    setState(() => _progress = value);
    if (value >= _part.completesAt) unawaited(_complete());
  }

  /// 5.8: marks the part done with a short Undo; the last part finishes the
  /// lesson (5.9).
  Future<void> _complete() async {
    if (_completing) return;
    _completing = true;
    _pause();
    final before = _part.progress;
    final lesson = await _repo.setPartProgress(widget.id, _part.id, 1);
    _completing = false;
    if (!mounted) return;
    setState(() => _lesson = lesson);
    if (lesson.done) {
      context.pushReplacement(Routes.lessonCompleted(widget.id));
      return;
    }
    final l10n = context.l10n;
    showToast(
      context,
      l10n.educationPartCompleted(
        _part.kind.name,
        lesson.doneParts,
        lesson.parts.length,
      ),
      action: l10n.educationUndo,
      onAction: () async {
        final undone = await _repo.setPartProgress(
          widget.id,
          _part.id,
          before,
        );
        if (mounted) {
          setState(() {
            _lesson = undone;
            _progress = before;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lesson = _lesson;
    return JcScaffold(
      title: lesson == null
          ? null
          : l10n.educationPartOf(widget.index + 1, lesson.parts.length),
      background: const ColoredBox(color: JcColors.canvas),
      child: _error != null
          ? JcStateMessage(
              icon: Icons.menu_book_outlined,
              title: l10n.educationLessonMissing,
              message: _error!.message(l10n),
            )
          : lesson == null
          ? const Center(child: CircularProgressIndicator())
          : _body(lesson),
    );
  }

  Widget _body(Lesson lesson) {
    final l10n = context.l10n;
    final part = _part;
    final next = widget.index + 1 < lesson.parts.length
        ? lesson.parts[widget.index + 1]
        : null;
    final percent = (_progress * 100).round();
    final article = part.kind == LessonKind.article;
    const muted = TextStyle(fontSize: 12, color: JcColors.muted);
    final children = <Widget>[
      switch (part.kind) {
        LessonKind.video => VideoPlayerBox(
          progress: _progress,
          length: _length,
          playing: _timer != null,
          onToggle: _toggle,
          onSeek: _advance,
          unavailable: part.unavailable,
          onRetry: _load,
        ),
        LessonKind.audio => AudioPlayerCard(
          title: part.title,
          byline: l10n.educationByline(
            lesson.teacher,
            lessonLength(context, part.kind, part.length),
          ),
          progress: _progress,
          length: _length,
          playing: _timer != null,
          speed: _speed,
          onToggle: _toggle,
          onSeek: _advance,
          onSpeed: () => setState(
            () => _speed =
                _speeds[(_speeds.indexOf(_speed) + 1) % _speeds.length],
          ),
        ),
        LessonKind.images => ImagesViewer(
          count: part.length,
          index: _index,
          onIndex: _seen,
        ),
        LessonKind.document => DocumentViewer(
          title: mockDocumentPage,
          page: _index,
          pages: part.length,
          onPage: _seen,
        ),
        LessonKind.article => const SizedBox.shrink(),
      },
      const SizedBox(height: 12),
      Text(
        part.kind == LessonKind.images ? mockImageTitle : part.title,
        style: TextStyle(
          fontSize: article ? 22 : 18,
          fontWeight: FontWeight.w600,
          color: article ? JcColors.navyDark : JcColors.text,
        ),
      ),
      Text(
        part.kind == LessonKind.images
            ? mockImageCaption
            : l10n.educationByline(
                lesson.teacher,
                article
                    ? l10n.educationReadPercent(
                        lessonLength(context, part.kind, part.length),
                        percent,
                      )
                    : lessonLength(context, part.kind, part.length),
              ),
        style: part.kind == LessonKind.images
            ? const TextStyle(fontSize: 14, color: JcColors.muted)
            : muted,
      ),
      const SizedBox(height: 12),
      if (part.unavailable)
        EducationNotice(l10n.educationOfflineNotice, warning: true)
      else if (part.done)
        AutoCompleteChip(l10n.educationCompleted, done: true)
      else if (!article)
        AutoCompleteChip(
          l10n.educationAutoCompletes(
            part.kind.name,
            percent,
            (_progress * part.length).round(),
            part.length,
          ),
        ),
      if (article) ..._articleBody(),
      if (part.kind == LessonKind.video) ...[
        const SizedBox(height: 12),
        Material(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: JcColors.border),
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
          child: ExpansionTile(
            leading: const Icon(Icons.description_outlined, size: 18),
            title: Text(
              l10n.educationTranscript,
              style: const TextStyle(fontSize: 14),
            ),
            shape: const Border(),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            children: [
              for (final line in mockTranscript)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(line, style: const TextStyle(fontSize: 14)),
                ),
            ],
          ),
        ),
      ],
      if (part.kind == LessonKind.audio) ...[
        const SizedBox(height: 12),
        _Transcript(progress: _progress),
      ],
      if (part.done && next != null) ...[
        const SizedBox(height: 16),
        SizedBox(
          height: 48,
          child: FilledButton(
            onPressed: () => context.pushReplacement(
              Routes.lessonPart(widget.id, widget.index + 1),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: JcColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(l10n.educationContinueToPart(widget.index + 2)),
          ),
        ),
      ] else if (next != null && !article) ...[
        const SizedBox(height: 16),
        Text(
          l10n.educationUpNext,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: JcColors.navyDark,
          ),
        ),
        const SizedBox(height: 8),
        LessonRow(
          kind: next.kind,
          title: next.title,
          meta: l10n.educationPartMeta(
            widget.index + 2,
            partMeta(context, next),
          ),
          progress: next.progress,
          onTap: () => context.pushReplacement(
            Routes.lessonPart(widget.id, widget.index + 1),
          ),
        ),
      ],
    ];
    return Stack(
      children: [
        Column(
          children: [
            if (article)
              LinearProgressIndicator(
                value: _progress,
                minHeight: 2,
                color: JcColors.primary,
                backgroundColor: Colors.transparent,
              ),
            Expanded(
              child: MediaQuery.withClampedTextScaling(
                minScaleFactor: _bigText ? 1.25 : 1,
                maxScaleFactor: _bigText ? 1.25 : 3,
                child: ListView(
                  controller: article ? _article : null,
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 80),
                  children: children,
                ),
              ),
            ),
          ],
        ),
        if (article)
          Positioned(
            right: 16,
            bottom: 24,
            child: FloatingActionButton.small(
              tooltip: l10n.educationTextSize,
              backgroundColor: Colors.white,
              onPressed: () => setState(() => _bigText = !_bigText),
              child: const Icon(Icons.text_fields),
            ),
          ),
      ],
    );
  }

  List<Widget> _articleBody() => [
    const SizedBox(height: 8),
    const Text(mockArticleIntro, style: TextStyle(fontSize: 15, height: 1.5)),
    const SizedBox(height: 12),
    Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: JcColors.tintBlue,
        border: Border.all(color: const Color(0xFFC9E7FF)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.educationKeyIdea,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: JcColors.primary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            mockArticleKeyIdea,
            style: TextStyle(fontSize: 14, color: JcColors.navyDark),
          ),
        ],
      ),
    ),
    const SizedBox(height: 16),
    Text(
      context.l10n.educationStepByStep,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    ),
    const SizedBox(height: 8),
    for (final (i, step) in mockArticleSteps.indexed)
      Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          context.l10n.educationStep(i + 1, step),
          style: const TextStyle(fontSize: 15, color: JcColors.secondaryText),
        ),
      ),
    const SizedBox(height: 16),
    Container(
      height: 160,
      decoration: BoxDecoration(
        color: JcColors.tintBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.image_outlined, color: JcColors.primary),
    ),
    // Room to scroll past the 90% mark on short screens.
    const SizedBox(height: 320),
  ];
}

/// The audio transcript with the current sentence highlighted.
class _Transcript extends StatelessWidget {
  const _Transcript({required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) {
    final current = (progress * mockTranscript.length).floor().clamp(
      0,
      mockTranscript.length - 1,
    );
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: JcColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.educationTranscript,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: JcColors.navyDark,
            ),
          ),
          const SizedBox(height: 8),
          for (final (i, line) in mockTranscript.indexed)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: i == current ? JcColors.tintBlue : null,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                line,
                style: TextStyle(
                  fontSize: 14,
                  color: i == current ? JcColors.text : JcColors.muted,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
