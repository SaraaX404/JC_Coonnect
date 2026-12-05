import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_icon_box.dart';
import 'package:material_ui/material_ui.dart';

/// 5.4 audio player: waveform, times, speed, ±15 s and play/pause.
class AudioPlayerCard extends StatelessWidget {
  const AudioPlayerCard({
    super.key,
    required this.title,
    required this.byline,
    required this.progress,
    required this.length,
    required this.playing,
    required this.speed,
    required this.onToggle,
    required this.onSeek,
    required this.onSpeed,
  });
  final String title;
  final String byline;
  final double progress;
  final Duration length;
  final bool playing;
  final double speed;
  final VoidCallback onToggle;
  final ValueChanged<double> onSeek;
  final VoidCallback onSpeed;

  static const _bars = 40;

  void _skip(int seconds) => onSeek(
    (progress + seconds / length.inSeconds).clamp(0, 1).toDouble(),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const muted = TextStyle(fontSize: 12, color: JcColors.muted);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: JcColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const EducationIconBox(
                icon: Icons.headphones_outlined,
                colors: (JcColors.tintBlue, JcColors.primary),
                size: 48,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(byline, style: muted),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 28,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for (var i = 0; i < _bars; i++)
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      height: 6.0 + (i * 7 % 22),
                      decoration: BoxDecoration(
                        color: i / _bars < progress
                            ? JcColors.primary
                            : JcColors.border,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(clock(length * progress), style: muted),
              Text(clock(length), style: muted),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: onSpeed,
                child: Text(
                  l10n.educationSpeed(speed.toString()),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: JcColors.text,
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.educationBack15,
                onPressed: () => _skip(-15),
                icon: const Icon(Icons.fast_rewind_outlined),
              ),
              IconButton.filled(
                tooltip: playing ? l10n.educationPause : l10n.educationPlay,
                onPressed: onToggle,
                iconSize: 28,
                style: IconButton.styleFrom(
                  backgroundColor: JcColors.primary,
                  fixedSize: const Size(56, 56),
                ),
                icon: Icon(playing ? Icons.pause : Icons.play_arrow),
              ),
              IconButton(
                tooltip: l10n.educationForward15,
                onPressed: () => _skip(15),
                icon: const Icon(Icons.fast_forward_outlined),
              ),
              const Icon(Icons.volume_up_outlined, color: JcColors.muted),
            ],
          ),
        ],
      ),
    );
  }
}
