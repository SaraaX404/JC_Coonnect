import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/domain/schoolmate.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_sheet_header.dart';
import 'package:material_ui/material_ui.dart';

/// 7.1–7.2 "Share with schoolmates": search, pick, add a note, share.
/// Pops how many schoolmates it was shared with.
class ShareSheet extends ConsumerStatefulWidget {
  const ShareSheet({super.key, required this.lessonId});
  final String lessonId;

  static Future<int?> show(BuildContext context, String lessonId) =>
      showModalBottomSheet<int>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (_) => ShareSheet(lessonId: lessonId),
      );

  @override
  ConsumerState<ShareSheet> createState() => _ShareSheetState();
}

class _ShareSheetState extends ConsumerState<ShareSheet> {
  final _note = TextEditingController();
  List<Schoolmate> _people = const [];
  final _picked = <Schoolmate>[];
  bool _sharing = false;

  @override
  void initState() {
    super.initState();
    unawaited(_search(''));
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _search(String query) async {
    final people = await ref
        .read(educationRepositoryProvider)
        .schoolmates(query);
    if (mounted) setState(() => _people = people);
  }

  void _toggle(Schoolmate s) => setState(
    () => _picked.any((p) => p.id == s.id)
        ? _picked.removeWhere((p) => p.id == s.id)
        : _picked.add(s),
  );

  Future<void> _share() async {
    setState(() => _sharing = true);
    try {
      await ref.read(educationRepositoryProvider).share(
        widget.lessonId,
        [for (final p in _picked) p.id],
        note: _note.text.trim(),
      );
      if (mounted) Navigator.pop(context, _picked.length);
    } on ApiException {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: JcColors.border),
    );
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EducationSheetHeader(title: l10n.educationShareTitle),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.all(16),
                children: [
                  TextField(
                    onChanged: _search,
                    decoration: InputDecoration(
                      hintText: l10n.educationShareSearch,
                      prefixIcon: const Icon(Icons.search, size: 18),
                      isDense: true,
                      border: border,
                      enabledBorder: border,
                    ),
                  ),
                  if (_picked.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final p in _picked)
                          InputChip(
                            avatar: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Text(
                                p.name[0],
                                style: const TextStyle(fontSize: 11),
                              ),
                            ),
                            label: Text(p.name.split(' ').first),
                            backgroundColor: JcColors.tintBlue,
                            side: const BorderSide(color: Color(0xFFC9E7FF)),
                            shape: const StadiumBorder(),
                            deleteIcon: const Icon(Icons.close, size: 12),
                            onDeleted: () => _toggle(p),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 4),
                  for (final s in _people)
                    InkWell(
                      onTap: () => _toggle(s),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: JcColors.track,
                              child: Text(
                                initialsOf(s.name),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: JcColors.navyDark,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    s.name,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    l10n.educationGradeClass(
                                      s.grade,
                                      s.className,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: JcColors.muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Checkbox(
                              value: _picked.any((p) => p.id == s.id),
                              shape: const CircleBorder(),
                              activeColor: JcColors.primary,
                              onChanged: (_) => _toggle(s),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _note,
                    maxLength: 200,
                    decoration: InputDecoration(
                      labelText: l10n.educationShareNote,
                      counterText: '',
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: border,
                      enabledBorder: border,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SizedBox(
                height: 48,
                child: FilledButton.icon(
                  onPressed: _picked.isEmpty || _sharing ? null : _share,
                  icon: const Icon(Icons.send_outlined, size: 16),
                  label: Text(l10n.educationShareButton(_picked.length)),
                  style: FilledButton.styleFrom(
                    backgroundColor: JcColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
