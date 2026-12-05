import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// 5.5 images part: swipe through [count] images with a counter and a
/// thumbnail strip. The pictures are placeholders until media is served.
class ImagesViewer extends StatefulWidget {
  const ImagesViewer({
    super.key,
    required this.count,
    required this.index,
    required this.onIndex,
  });
  final int count;
  final int index;
  final ValueChanged<int> onIndex;

  @override
  State<ImagesViewer> createState() => _ImagesViewerState();
}

class _ImagesViewerState extends State<ImagesViewer> {
  late final _pages = PageController(initialPage: widget.index);

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      AspectRatio(
        aspectRatio: 1,
        child: Stack(
          children: [
            PageView.builder(
              controller: _pages,
              itemCount: widget.count,
              onPageChanged: widget.onIndex,
              itemBuilder: (_, _) => Container(
                decoration: BoxDecoration(
                  color: JcColors.tintBlue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.image_outlined,
                  size: 40,
                  color: JcColors.primary,
                ),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: JcColors.text,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${widget.index + 1} / ${widget.count}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      SizedBox(
        height: 44,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: widget.count,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (_, i) => InkWell(
            onTap: () => _pages.jumpToPage(i),
            child: Container(
              width: 44,
              decoration: BoxDecoration(
                color: JcColors.tintBlue,
                border: Border.all(
                  color: i == widget.index
                      ? JcColors.primary
                      : Colors.transparent,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.image_outlined,
                size: 18,
                color: JcColors.primary,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
