import 'dart:async';

import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

enum ToastKind { success, info, error }

ScaffoldFeatureController<MaterialBanner, MaterialBannerClosedReason>? _current;

/// Figma toast: a banner at the top with an icon and a close button. It
/// hides itself after 3 seconds and stays up across navigation, so a screen
/// can show it and pop.
void showToast(
  BuildContext context,
  String text, {
  ToastKind kind = ToastKind.success,
}) {
  final messenger = ScaffoldMessenger.of(context)..hideCurrentMaterialBanner();
  final (background, border, icon) = switch (kind) {
    ToastKind.success => (
      const Color(0xFFEFFAF1),
      JcColors.green,
      Icons.check_box_rounded,
    ),
    ToastKind.info => (JcColors.tintBlue, JcColors.primary, Icons.info),
    ToastKind.error => (
      const Color(0xFFFEF2F2),
      JcColors.error,
      Icons.error_rounded,
    ),
  };
  final controller = messenger.showMaterialBanner(
    MaterialBanner(
      backgroundColor: background,
      dividerColor: border,
      leading: Icon(icon, color: border),
      content: Text(
        text,
        style: const TextStyle(fontSize: 14, color: JcColors.text),
      ),
      actions: [
        IconButton(
          tooltip: context.l10n.commonClose,
          onPressed: messenger.hideCurrentMaterialBanner,
          icon: Icon(Icons.close, color: border),
        ),
      ],
    ),
  );
  _current = controller;
  Timer(const Duration(seconds: 3), () {
    if (identical(_current, controller)) controller.close();
  });
}
