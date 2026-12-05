import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_sheet_header.dart';
import 'package:material_ui/material_ui.dart';

/// One action of an [OptionSheet].
typedef SheetOption<T> = ({T value, IconData icon, String label, bool danger});

/// A titled sheet of icon actions (3.6 lesson options, 6.7 comment
/// options). Pops the chosen value.
class OptionSheet<T> extends StatelessWidget {
  const OptionSheet({super.key, required this.title, required this.options});
  final String title;
  final List<SheetOption<T>> options;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<SheetOption<T>> options,
  }) => showModalBottomSheet<T>(
    context: context,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => OptionSheet<T>(title: title, options: options),
  );

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        EducationSheetHeader(title: title),
        for (final option in options)
          ListTile(
            leading: Icon(
              option.icon,
              color: option.danger ? JcColors.error : JcColors.text,
            ),
            title: Text(
              option.label,
              style: TextStyle(
                fontSize: 15,
                color: option.danger ? JcColors.error : JcColors.text,
              ),
            ),
            onTap: () => Navigator.pop(context, option.value),
          ),
        const SizedBox(height: 8),
      ],
    ),
  );
}
