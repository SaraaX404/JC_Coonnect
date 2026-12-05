import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_icon_box.dart';
import 'package:material_ui/material_ui.dart';

/// A selectable subject in the picker (8.2, 10.1): icon, name, "Core
/// subject" or "Elective", and a radio. Selected rows turn blue.
class SubjectOptionTile extends StatelessWidget {
  const SubjectOptionTile({
    super.key,
    required this.icon,
    required this.name,
    required this.core,
    required this.selected,
    required this.onTap,
  });
  final IconData icon;
  final String name;
  final bool core;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? JcColors.softBlue : Colors.white,
    shape: RoundedRectangleBorder(
      side: BorderSide(
        color: selected ? JcColors.primary : JcColors.border,
        width: selected ? 1.5 : 1,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Semantics(
        checked: selected,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              EducationIconBox(
                icon: icon,
                colors: selected
                    ? (JcColors.primary, Colors.white)
                    : (JcColors.tintBlue, JcColors.primary),
                size: 40,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      context.l10n.educationCategory(
                        core ? 'core' : 'elective',
                      ),
                      style: const TextStyle(
                        fontSize: 11,
                        color: JcColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_off,
                size: 20,
                color: selected ? JcColors.primary : JcColors.border,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
