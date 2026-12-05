import 'package:go_router/go_router.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/child_row.dart';
import 'package:material_ui/material_ui.dart';

/// Parent 1.1: "Whose progress do you want to see?" and a card per child.
class ChooseChildView extends StatelessWidget {
  const ChooseChildView({super.key, required this.children});
  final List<api.Child> children;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
      children: [
        Text(
          l10n.educationParentTitle,
          style: const TextStyle(
            fontSize: 18,
            height: 1.55,
            fontWeight: FontWeight.w600,
            color: JcColors.navyDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.educationParentMessage,
          style: const TextStyle(fontSize: 14, color: JcColors.muted),
        ),
        const SizedBox(height: 12),
        for (final child in children) ...[
          Material(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: JcColors.border),
              borderRadius: BorderRadius.circular(14),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => context.push(Routes.educationChild(child.id)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ChildRow(
                  child: child,
                  trailing: const Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: JcColors.muted,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        Text(
          l10n.educationParentMissingChild,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: JcColors.muted),
        ),
      ],
    );
  }
}
