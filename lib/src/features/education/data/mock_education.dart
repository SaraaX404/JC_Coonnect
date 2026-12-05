// Demo content shown until the backend serves lessons, exams, comments,
// sharing and usage. Not translated on purpose. Subjects are matched by
// their code (seeded in tool/seed_dev_backend.py).
import 'package:jc_connect_app/src/features/education/domain/exam.dart';
import 'package:jc_connect_app/src/features/education/domain/learning_usage.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_comment.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';
import 'package:jc_connect_app/src/features/education/domain/schoolmate.dart';
import 'package:jc_connect_app/src/features/education/domain/shared_lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/teacher_answer.dart';

const mockTeachers = {
  'MATH': 'Mr. Williams',
  'ENGL': 'Mrs. Campbell',
  'COMM': 'Mrs. Campbell',
  'BIO': 'Ms. Grant',
  'HSB': 'Ms. Grant',
  'CHEM': 'Mr. Thompson',
  'PHYS': 'Mr. Thompson',
  'GEOG': 'Mrs. Reid',
  'HIST': 'Mr. Clarke',
  'IT': 'Mr. Henry',
  'EDPM': 'Mr. Henry',
  'SPAN': 'Sra. Lopez',
  'POB': 'Mrs. Francis',
};

final _updated = DateTime(2026, 11, 12);

Lesson _single(
  String id,
  String code,
  String subject,
  String title,
  LessonKind kind,
  int length, {
  int term = 1,
  double progress = 0,
  bool unavailable = false,
  bool commentsOff = false,
}) => Lesson(
  id: id,
  subjectCode: code,
  subject: subject,
  term: term,
  title: title,
  teacher: mockTeachers[code] ?? '',
  updatedAt: _updated,
  about: 'A short $subject lesson: $title.',
  commentsOff: commentsOff,
  parts: [
    LessonPart(
      id: '$id-1',
      title: title,
      kind: kind,
      length: length,
      progress: progress,
      unavailable: unavailable,
    ),
  ],
);

final mockLessons = <Lesson>[
  _single(
    'math-1',
    'MATH',
    'Mathematics',
    'Introduction to algebraic expressions',
    LessonKind.article,
    6,
    progress: 1,
  ),
  _single(
    'math-2',
    'MATH',
    'Mathematics',
    'Linear equations explained',
    LessonKind.video,
    11,
    progress: 1,
  ),
  Lesson(
    id: 'math-3',
    subjectCode: 'MATH',
    subject: 'Mathematics',
    term: 1,
    title: 'Solving quadratic equations by factorising',
    teacher: 'Mr. Williams',
    updatedAt: _updated,
    about:
        'Learn to solve quadratic equations by factorising. You’ll practise '
        'spotting common factors, using the zero-product property and '
        'checking your answers.',
    parts: const [
      LessonPart(
        id: 'math-3-1',
        title: 'Factorising basics — watch first',
        kind: LessonKind.video,
        length: 11,
        progress: 1,
      ),
      LessonPart(
        id: 'math-3-2',
        title: 'Key terms and rules',
        kind: LessonKind.article,
        length: 5,
        progress: 1,
      ),
      LessonPart(
        id: 'math-3-3',
        title: 'Worked example diagrams',
        kind: LessonKind.images,
        length: 8,
        progress: 3 / 8,
      ),
      LessonPart(
        id: 'math-3-4',
        title: 'Teacher’s audio recap',
        kind: LessonKind.audio,
        length: 6,
      ),
      LessonPart(
        id: 'math-3-5',
        title: 'Practice worksheet',
        kind: LessonKind.document,
        length: 4,
      ),
    ],
  ),
  _single(
    'math-4',
    'MATH',
    'Mathematics',
    'Quadratic formula — worked examples',
    LessonKind.document,
    12,
  ),
  _single(
    'math-5',
    'MATH',
    'Mathematics',
    'Graphing parabolas: step-by-step',
    LessonKind.images,
    8,
  ),
  _single(
    'math-6',
    'MATH',
    'Mathematics',
    'Podcast: maths in everyday life',
    LessonKind.audio,
    14,
  ),
  _single(
    'math-7',
    'MATH',
    'Mathematics',
    'Completing the square',
    LessonKind.video,
    9,
  ),
  _single(
    'math-8',
    'MATH',
    'Mathematics',
    'Graphs of quadratic functions',
    LessonKind.video,
    10,
    progress: 1,
  ),
  _single(
    'math-9',
    'MATH',
    'Mathematics',
    'Quadratics in projectile motion',
    LessonKind.article,
    7,
    term: 2,
  ),
  _single(
    'math-10',
    'MATH',
    'Mathematics',
    'Simultaneous equations',
    LessonKind.video,
    12,
    term: 2,
  ),
  _single(
    'math-11',
    'MATH',
    'Mathematics',
    'Probability basics',
    LessonKind.article,
    6,
    term: 3,
  ),
  _single(
    'engl-1',
    'ENGL',
    'English Language',
    'Reading Macbeth: Act 1 discussion',
    LessonKind.audio,
    18,
    progress: 1,
  ),
  _single(
    'engl-2',
    'ENGL',
    'English Language',
    'Writing a persuasive essay',
    LessonKind.article,
    8,
    progress: .5,
  ),
  _single(
    'engl-3',
    'ENGL',
    'English Language',
    'Comprehension: finding the main idea',
    LessonKind.video,
    10,
  ),
  _single(
    'chem-1',
    'CHEM',
    'Chemistry',
    'Balancing chemical equations',
    LessonKind.article,
    7,
  ),
  _single(
    'chem-2',
    'CHEM',
    'Chemistry',
    'The chemistry of cooking',
    LessonKind.audio,
    22,
    progress: .45,
  ),
  _single(
    'chem-3',
    'CHEM',
    'Chemistry',
    'The periodic table',
    LessonKind.images,
    6,
    progress: 1,
  ),
  _single(
    'bio-1',
    'BIO',
    'Biology',
    'Cell division: mitosis explained',
    LessonKind.video,
    12,
  ),
  _single(
    'bio-2',
    'BIO',
    'Biology',
    'Photosynthesis',
    LessonKind.article,
    6,
    progress: 1,
  ),
  _single(
    'hist-1',
    'HIST',
    'History',
    'The Taino and the Kalinago',
    LessonKind.article,
    9,
    progress: 1,
  ),
  _single(
    'hist-2',
    'HIST',
    'History',
    'Emancipation in Jamaica',
    LessonKind.video,
    15,
    unavailable: true,
    commentsOff: true,
  ),
  _single(
    'it-1',
    'IT',
    'Information Technology',
    'Inside a computer',
    LessonKind.images,
    7,
  ),
  _single(
    'it-2',
    'IT',
    'Information Technology',
    'Spreadsheets: formulas',
    LessonKind.video,
    13,
  ),
  _single(
    'span-1',
    'SPAN',
    'Spanish',
    'Greetings and introductions',
    LessonKind.audio,
    9,
  ),
  _single(
    'pob-1',
    'POB',
    'Principles of Business',
    'What is a business?',
    LessonKind.article,
    6,
    progress: 1,
  ),
  _single(
    'pob-2',
    'POB',
    'Principles of Business',
    'Marketing mix',
    LessonKind.video,
    11,
  ),
];

final mockExams = <Exam>[
  Exam(
    subjectCode: 'MATH',
    subject: 'Mathematics',
    term: 1,
    startsAt: DateTime(2026, 12, 9, 9),
    endsAt: DateTime(2026, 12, 9, 11),
    place: 'Ashenheim Hall',
  ),
  Exam(
    subjectCode: 'ENGL',
    subject: 'English Language',
    term: 1,
    startsAt: DateTime(2026, 12, 10, 9),
    endsAt: DateTime(2026, 12, 10, 11, 30),
    place: 'Karl Auditorium',
  ),
  Exam(
    subjectCode: 'BIO',
    subject: 'Biology',
    term: 1,
    startsAt: DateTime(2026, 12, 11, 9),
    endsAt: DateTime(2026, 12, 11, 11),
    place: 'Science Block',
  ),
  Exam(
    subjectCode: 'HIST',
    subject: 'History',
    term: 1,
    startsAt: DateTime(2026, 12, 14, 9),
    endsAt: DateTime(2026, 12, 14, 10, 30),
    place: 'Ashenheim Hall',
  ),
  Exam(
    subjectCode: 'IT',
    subject: 'Information Technology',
    term: 1,
    startsAt: DateTime(2026, 12, 15, 9),
    endsAt: DateTime(2026, 12, 15, 10),
    place: 'Computer Lab',
  ),
  Exam(
    subjectCode: 'CHEM',
    subject: 'Chemistry',
    term: 1,
    startsAt: DateTime(2026, 12, 16, 9),
    endsAt: DateTime(2026, 12, 16, 11),
    place: 'Science Block',
  ),
  Exam(
    subjectCode: 'MATH',
    subject: 'Mathematics',
    term: 3,
    startsAt: DateTime(2027, 6, 16, 9),
    endsAt: DateTime(2027, 6, 16, 11),
    place: 'Ashenheim Hall',
    confirmed: false,
  ),
  Exam(
    subjectCode: 'ENGL',
    subject: 'English Language',
    term: 3,
    startsAt: DateTime(2027, 6, 17, 9),
    endsAt: DateTime(2027, 6, 17, 11),
    place: 'Karl Auditorium',
    confirmed: false,
  ),
];

List<LessonComment> mockComments(DateTime now) => [
  LessonComment(
    id: 'c-1',
    author: 'Aaliyah Morgan',
    grade: 'Grade 10',
    createdAt: now.subtract(const Duration(hours: 2)),
    body:
        'Can someone explain why we set the equation to zero before '
        'factorising?',
    question: true,
    likes: 8,
    answer: TeacherAnswer(
      teacher: 'Mr. Williams',
      createdAt: now.subtract(const Duration(hours: 1)),
      body:
          'Great question! The zero-product property only works when one '
          'side equals zero, so we move every term to one side first.',
    ),
  ),
  LessonComment(
    id: 'c-2',
    author: 'Jordan Lee',
    grade: 'Grade 10',
    createdAt: now.subtract(const Duration(hours: 3)),
    body: 'Is the quadratic formula in the Term 1 test or only in Term 2?',
    question: true,
    likes: 3,
  ),
  LessonComment(
    id: 'c-3',
    author: 'Priya Nair',
    grade: 'Grade 10',
    createdAt: now.subtract(const Duration(hours: 5)),
    body:
        'The graphing part (3) finally made this click for me. Thanks Mr. '
        'Williams!',
    likes: 12,
    replies: [
      LessonComment(
        id: 'c-3-1',
        author: 'Daniel Brown',
        grade: 'Grade 10',
        createdAt: now.subtract(const Duration(hours: 4)),
        body: 'Same here, the diagrams helped a lot.',
        likes: 2,
      ),
    ],
  ),
];

const mockSchoolmates = [
  Schoolmate(
    id: 's-1',
    name: 'Daniel Brown',
    grade: 'Grade 10',
    className: '10B',
  ),
  Schoolmate(
    id: 's-2',
    name: 'Aaliyah Morgan',
    grade: 'Grade 10',
    className: '10A',
  ),
  Schoolmate(
    id: 's-3',
    name: 'Jordan Lee',
    grade: 'Grade 10',
    className: '10B',
  ),
  Schoolmate(
    id: 's-4',
    name: 'Priya Nair',
    grade: 'Grade 10',
    className: '10C',
  ),
  Schoolmate(
    id: 's-5',
    name: 'Kemar Smith',
    grade: 'Grade 10',
    className: '10A',
  ),
  Schoolmate(
    id: 's-6',
    name: 'Tia Campbell',
    grade: 'Grade 10',
    className: '10D',
  ),
];

const mockSharedWithMe = [
  SharedLesson(lessonId: 'chem-1', sharedBy: 'Daniel Brown'),
  SharedLesson(lessonId: 'bio-1', sharedBy: 'Aaliyah Morgan'),
];

const mockRecentSearches = [
  'quadratic',
  'photosynthesis',
  'Macbeth',
  'periodic table',
];

const mockSuggestedSearches = ['Videos', 'Past papers', 'Revision'];

/// Words a comment may not contain (6.10).
const mockBlockedWords = ['stupid', 'idiot', 'dumb'];

LearningUsage mockUsage(DateTime now) => LearningUsage(
  minutesThisWeek: 260,
  minutesVsLastWeek: 35,
  activeDays: 5,
  lastActive: now,
);

// Shared content of every part's player.
const mockArticleIntro =
    'A quadratic equation has the form ax² + bx + c = 0. To solve it by '
    'factorising we rewrite the left-hand side as a product of two brackets.';
const mockArticleKeyIdea =
    'If a × b = 0, then a = 0 or b = 0. This is the zero-product property.';
const mockArticleSteps = [
  'Move all terms to one side.',
  'Factorise the expression.',
  'Set each bracket equal to zero.',
  'Solve and check.',
];
const mockTranscript = [
  'To recap: always move every term to one side so the equation equals '
      'zero.',
  'Then factorise, set each bracket equal to zero, and solve for x.',
  'Finally, substitute back to check both answers.',
];
const mockImageTitle = 'Worked example: x² − 5x + 6 = 0';
const mockImageCaption =
    'Find two numbers that multiply to 6 and add to −5, then split the '
    'middle term.';
const mockDocumentPage = 'Worksheet: quadratic equations';
