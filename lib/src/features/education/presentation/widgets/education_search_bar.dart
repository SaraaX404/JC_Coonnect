import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Education home's "Search lessons, subjects…" field and filter button;
/// both open the search screen.
class EducationSearchBar extends StatelessWidget {
  const EducationSearchBar({
    super.key,
    required this.onSearch,
    required this.onFilter,
  });
  final VoidCallback onSearch;
  final VoidCallback onFilter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shape = RoundedRectangleBorder(
      side: const BorderSide(color: JcColors.border),
      borderRadius: BorderRadius.circular(12),
    );
    return Row(
      children: [
        Expanded(
          child: Material(
            color: Colors.white,
            shape: shape,
            child: InkWell(
              customBorder: shape,
              onTap: onSearch,
              child: SizedBox(
                height: 44,
                child: Row(
                  children: [
                    const SizedBox(width: 12),
                    const Icon(Icons.search, size: 16, color: JcColors.muted),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.educationSearchHint,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          color: JcColors.muted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          tooltip: l10n.educationFilters,
          onPressed: onFilter,
          icon: const Icon(Icons.tune, size: 20),
          style: IconButton.styleFrom(
            fixedSize: const Size(44, 44),
            backgroundColor: Colors.white,
            shape: shape,
          ),
        ),
      ],
    );
  }
}
