import 'package:dio/dio.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';

import 'education_fixtures.dart';

/// Answers the education API calls from fields the test sets; the demo
/// lessons, comments and exams stay the real in-memory ones.
class FakeEducationRepository extends EducationRepository {
  // The client is never called: every API method is overridden below.
  FakeEducationRepository({api.MyEducation? data, this.kids = const []})
    : data = data ?? myEducation(),
      super(api.JcApi(Dio()));

  api.MyEducation data;
  List<api.Child> kids;
  final saved = <List<String>>[];

  Override get asOverride =>
      educationRepositoryProvider.overrideWithValue(this);

  @override
  Future<api.MyEducation> education({String? studentId}) async => data;

  @override
  Future<api.MyEducation> saveSubjects(List<String> subjectIds) async {
    saved.add(subjectIds);
    return data = data.copyWith(selectedSubjectIds: subjectIds);
  }

  @override
  Future<List<api.Child>> children() async => kids;
}
