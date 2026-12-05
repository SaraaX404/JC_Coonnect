import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_skeleton_box.dart';
import 'package:material_ui/material_ui.dart';

/// 5.7 document part: one page at a time with ‹ Page 3 of 4 ›. Pages are
/// placeholders until documents are served.
class DocumentViewer extends StatelessWidget {
  const DocumentViewer({
    super.key,
    required this.title,
    required this.page,
    required this.pages,
    required this.onPage,
  });
  final String title;
  final int page;
  final int pages;
  final ValueChanged<int> onPage;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: JcColors.border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < 9; i++) ...[
                JcSkeletonBox(
                  width: i.isOdd ? 220 : double.infinity,
                  height: 8,
                ),
                const SizedBox(height: 14),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              tooltip: l10n.educationPreviousPage,
              onPressed: page > 0 ? () => onPage(page - 1) : null,
              icon: const Icon(Icons.chevron_left),
            ),
            Text(
              l10n.educationPageOf(page + 1, pages),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            IconButton(
              tooltip: l10n.educationNextPage,
              onPressed: page < pages - 1 ? () => onPage(page + 1) : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }
}
