import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:material_ui/material_ui.dart';

/// 5.3 video player, 5.11 when it can't load. Playback is simulated by the
/// part screen; this only draws it.
class VideoPlayerBox extends StatelessWidget {
  const VideoPlayerBox({
    super.key,
    required this.progress,
    required this.length,
    required this.playing,
    required this.onToggle,
    required this.onSeek,
    this.unavailable = false,
    this.onRetry,
  });
  final double progress;
  final Duration length;
  final bool playing;
  final VoidCallback onToggle;
  final ValueChanged<double> onSeek;
  final bool unavailable;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const white = TextStyle(fontSize: 12, color: Colors.white);
    return AspectRatio(
      aspectRatio: 16 / 10,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF020617),
          borderRadius: BorderRadius.circular(12),
        ),
        child: unavailable
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off, color: Colors.white, size: 28),
                  const SizedBox(height: 8),
                  Text(
                    l10n.educationCantPlay,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh, size: 16),
                    label: Text(l10n.educationRetry),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: JcColors.text,
                    ),
                  ),
                ],
              )
            : Column(
                children: [
                  Expanded(
                    child: Center(
                      child: IconButton(
                        tooltip: playing
                            ? l10n.educationPause
                            : l10n.educationPlay,
                        onPressed: onToggle,
                        iconSize: 32,
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          fixedSize: const Size(56, 56),
                        ),
                        icon: Icon(
                          playing ? Icons.pause : Icons.play_arrow_outlined,
                          color: JcColors.primary,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
                    child: Row(
                      children: [
                        Text(clock(length * progress), style: white),
                        Expanded(
                          child: Slider(
                            value: progress,
                            onChanged: onSeek,
                            activeColor: JcColors.primary,
                            inactiveColor: Colors.white24,
                            semanticFormatterCallback: (v) => clock(length * v),
                          ),
                        ),
                        Text(clock(length), style: white),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
