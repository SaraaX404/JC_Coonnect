import 'package:intl/intl.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/domain/exam.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';
import 'package:material_ui/material_ui.dart';

/// How the Education screens show lessons, subjects, terms and exams.
String _locale(BuildContext context) =>
    Localizations.localeOf(context).toString();

IconData lessonKindIcon(LessonKind kind) => switch (kind) {
  LessonKind.video => Icons.videocam_outlined,
  LessonKind.audio => Icons.headphones_outlined,
  LessonKind.images => Icons.image_outlined,
  LessonKind.article => Icons.newspaper_outlined,
  LessonKind.document => Icons.description_outlined,
};

/// Icon box background and icon colour per kind (Figma lesson rows).
(Color, Color) lessonKindColors(LessonKind kind) => switch (kind) {
  LessonKind.video => (JcColors.tintBlue, JcColors.primary),
  LessonKind.article => (JcColors.track, JcColors.text),
  LessonKind.images => (JcColors.tintGreen, JcColors.green),
  LessonKind.audio => (JcColors.tintYellow, JcColors.amber),
  LessonKind.document => (JcColors.tintRed, JcColors.error),
};

/// "Video", "Audio", "Images", "Article", "Document".
String lessonKindLabel(BuildContext context, LessonKind kind) =>
    context.l10n.educationKind(kind.name);

/// "11 min", "5 min read", "8 images", "12 pages".
String lessonLength(BuildContext context, LessonKind kind, int length) =>
    context.l10n.educationLength(kind.name, length);

/// "Video · 11 min".
String partMeta(BuildContext context, LessonPart part) =>
    context.l10n.educationMeta(
      lessonKindLabel(context, part.kind),
      lessonLength(context, part.kind, part.length),
    );

String lessonMeta(BuildContext context, Lesson lesson) =>
    partMeta(context, lesson.parts.first);

IconData subjectIcon(String code) => switch (code) {
  'MATH' => Icons.calculate_outlined,
  'ENGL' => Icons.menu_book_outlined,
  'COMM' => Icons.forum_outlined,
  'IT' => Icons.desktop_windows_outlined,
  'EDPM' => Icons.description_outlined,
  'BIO' => Icons.eco_outlined,
  'HSB' => Icons.people_outline,
  'CHEM' => Icons.science_outlined,
  'PHYS' => Icons.bolt_outlined,
  'HIST' => Icons.account_balance_outlined,
  'SPAN' => Icons.chat_bubble_outline,
  'POB' => Icons.attach_money,
  'GEOG' => Icons.public,
  'PE' => Icons.sports_soccer_outlined,
  _ => Icons.school_outlined,
};

/// The subject card tints cycle blue, yellow, green, red (Figma 1.1).
(Color, Color) subjectColors(int index) => const [
  (JcColors.tintBlue, JcColors.primary),
  (JcColors.tintYellow, JcColors.amber),
  (JcColors.tintGreen, JcColors.green),
  (JcColors.tintRed, JcColors.error),
][index % 4];

DateTime? _date(String? value) =>
    value == null ? null : DateTime.tryParse(value);

/// When [term] opens; null when the school hasn't set its dates.
DateTime? termStart(api.Term term) => _date(term.startDate);

/// A term without dates counts as open.
bool termOpen(api.Term term, DateTime now) =>
    !(termStart(term)?.isAfter(now) ?? false);

/// The term running at [now], else the last one that started, else 1.
int currentTerm(List<api.Term> terms, DateTime now) {
  var current = 1;
  for (final term in terms) {
    if (termOpen(term, now)) current = term.termNumber;
  }
  return current;
}

/// "Jan 8".
String shortDate(BuildContext context, DateTime at) =>
    DateFormat.MMMd(_locale(context)).format(at);

/// "January 8, 2027".
String longDate(BuildContext context, DateTime at) =>
    DateFormat.yMMMMd(_locale(context)).format(at);

/// "Wed, Dec 9".
String dayDate(BuildContext context, DateTime at) =>
    DateFormat.MMMEd(_locale(context)).format(at);

/// "9:00 – 11:00 AM".
String examTimes(BuildContext context, Exam exam) {
  final time = DateFormat.jm(_locale(context));
  return context.l10n.eventTimeRange(
    time.format(exam.startsAt),
    time.format(exam.endsAt),
  );
}

/// "Wed, Dec 9 · 9:00 – 11:00 AM · Ashenheim Hall".
String examWhen(BuildContext context, Exam exam) =>
    context.l10n.educationExamWhen(
      dayDate(context, exam.startsAt),
      examTimes(context, exam),
      exam.place,
    );

/// "Today", "Tomorrow", "In 3 days", "In 4 weeks".
String examCountdown(BuildContext context, Exam exam, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(
    exam.startsAt.year,
    exam.startsAt.month,
    exam.startsAt.day,
  );
  final days = day.difference(today).inDays;
  final l10n = context.l10n;
  if (days <= 0) return l10n.educationExamToday;
  if (days < 14) return l10n.educationExamInDays(days);
  return l10n.educationExamInWeeks(days ~/ 7);
}

/// "DEC".
String monthBadge(BuildContext context, DateTime at) =>
    DateFormat.MMM(_locale(context)).format(at).toUpperCase();

/// Initials of a display name ("Malik Brown" → "MB").
String initialsOf(String name) => name
    .split(' ')
    .where((part) => part.isNotEmpty)
    .take(2)
    .map((part) => part[0].toUpperCase())
    .join();

/// "4h 20m", "35m".
String minutesLabel(BuildContext context, int minutes) =>
    context.l10n.educationMinutes(minutes ~/ 60, minutes % 60);

/// "04:12".
String clock(Duration at) =>
    '${at.inMinutes.toString().padLeft(2, '0')}:'
    '${(at.inSeconds % 60).toString().padLeft(2, '0')}';
