import 'package:jc_api/jc_api.dart' as api;

/// Server-shaped `/me/education` for a Grade 10 student; [selected] are the
/// chosen subject ids. Parsed through the generated model so a fixture
/// that drifts from openapi.yaml fails loudly.
api.MyEducation myEducation({List<String> selected = const ['s-math']}) =>
    api.MyEducation.fromJson({
      'student': {'id': 'u-1', 'name': 'Test Student'},
      'grade': {
        'id': 'g-10',
        'name': 'Grade 10',
        'code': '10',
        'level': 'upper_school',
      },
      'grades': [
        {
          'id': 'g-10',
          'name': 'Grade 10',
          'code': '10',
          'level': 'upper_school',
        },
      ],
      'terms': [
        for (final (n, start, end) in [
          (1, '2026-09-01', '2026-12-18'),
          (2, '2027-01-08', '2027-04-02'),
          (3, '2027-04-22', '2027-07-02'),
        ])
          {
            'id': 't-$n',
            'term_number': n,
            'name': 'Term $n',
            'start_date': start,
            'end_date': end,
          },
      ],
      'subjects': [
        _subject('s-math', 'Mathematics', 'MATH', 'core'),
        _subject('s-engl', 'English Language', 'ENGL', 'core'),
        _subject('s-chem', 'Chemistry', 'CHEM', 'elective'),
      ],
      'selected_subject_ids': selected,
    });

Map<String, Object?> _subject(
  String id,
  String name,
  String code,
  String category,
) => {
  'id': id,
  'name': name,
  'code': code,
  'category': category,
  'description': '',
  'exam_board': '',
  'grade_ids': ['g-10'],
};

api.Child child(String id, String name) =>
    api.Child.fromJson({'id': id, 'name': name, 'grade': 'Grade 10'});
