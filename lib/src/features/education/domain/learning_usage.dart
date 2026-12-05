/// What a guardian sees of a child's week (parent 2.1).
class LearningUsage {
  const LearningUsage({
    required this.minutesThisWeek,
    required this.minutesVsLastWeek,
    required this.activeDays,
    required this.lastActive,
  });
  final int minutesThisWeek;
  final int minutesVsLastWeek;
  final int activeDays;
  final DateTime lastActive;
}
