import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The four reactions with their counts (2.4). One per member: tapping the
/// active one removes it ([onReact] gets null), [onReact] null disables.
class ReactionBar extends StatelessWidget {
  const ReactionBar({
    super.key,
    required this.counts,
    required this.mine,
    required this.onReact,
  });
  final api.ReactionCounts counts;
  final api.ReactionKindEnum? mine;
  final ValueChanged<api.ReactionKindEnum?>? onReact;

  static const kinds = [
    (api.ReactionKindEnum.like, '👍'),
    (api.ReactionKindEnum.heart, '❤️'),
    (api.ReactionKindEnum.celebrate, '🎉'),
    (api.ReactionKindEnum.clap, '🙌'),
  ];

  static int countOf(api.ReactionCounts counts, api.ReactionKindEnum kind) =>
      switch (kind.toJson()) {
        'like' => counts.like,
        'heart' => counts.heart,
        'celebrate' => counts.celebrate,
        'clap' => counts.clap,
        _ => 0,
      };

  /// [counts] after the caller's reaction moves from [from] to [to].
  static api.ReactionCounts moved(
    api.ReactionCounts counts,
    api.ReactionKindEnum? from,
    api.ReactionKindEnum? to,
  ) {
    int delta(String kind) =>
        (to?.toJson() == kind ? 1 : 0) - (from?.toJson() == kind ? 1 : 0);
    return counts.copyWith(
      like: counts.like + delta('like'),
      heart: counts.heart + delta('heart'),
      celebrate: counts.celebrate + delta('celebrate'),
      clap: counts.clap + delta('clap'),
    );
  }

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final (kind, emoji) in kinds)
        _ReactionChip(
          emoji: emoji,
          tooltip: context.l10n.eventReaction(kind.toJson()),
          count: countOf(counts, kind),
          selected: kind == mine,
          onTap: onReact == null
              ? null
              : () => onReact!(kind == mine ? null : kind),
        ),
    ],
  );
}

class _ReactionChip extends StatelessWidget {
  const _ReactionChip({
    required this.emoji,
    required this.tooltip,
    required this.count,
    required this.selected,
    required this.onTap,
  });
  final String emoji;
  final String tooltip;
  final int count;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: selected ? JcColors.selectedBlue : Colors.white,
          border: Border.all(
            color: selected ? JcColors.primary : JcColors.border,
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              const Icon(Icons.check, size: 14, color: JcColors.primary),
              const SizedBox(width: 4),
            ],
            Text(emoji, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 6),
            Text(
              '$count',
              style: TextStyle(
                fontSize: 13,
                color: selected ? JcColors.primary : JcColors.text,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
