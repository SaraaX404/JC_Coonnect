/// Every route path in the app. Screens navigate with
/// `context.push(Routes.x)`, never by importing another screen.
abstract final class Routes {
  static const welcome = '/';
  static const login = '/login';
  static const resetPassword = '/login/reset-password';
  static const loginVerify = '/login/verify';
  static const sessionExpired = '/session-expired';

  static const signUp = '/sign-up';
  static const signUpAccount = '/sign-up/account';
  static const signUpVerify = '/sign-up/verify';
  static const signUpStudent = '/sign-up/student';
  static const signUpGuardians = '/sign-up/guardians';
  static const signUpParent = '/sign-up/parent';
  static const signUpTeacher = '/sign-up/teacher';
  static const signUpOldBoy = '/sign-up/old-boy';
  static const signUpTerms = '/sign-up/terms';
  static const signUpReview = '/sign-up/review';
  static const signUpSubmitted = '/sign-up/submitted';

  static const home = '/home';

  static const events = '/events';
  static String event(String id) => '/events/$id';
  static String eventDonate(String id) => '/events/$id/donate';
  static String eventParticipants(String id) => '/events/$id/participants';
  static String eventComments(String id) => '/events/$id/comments';

  static const education = '/education';
  static const educationChooseSubjects = '/education/choose-subjects';
  static const educationMySubjects = '/education/my-subjects';
  static const educationSearch = '/education/search';
  static const educationSearchFilters = '/education/search?filters=1';
  static String educationExams([String? studentId]) => studentId == null
      ? '/education/exams'
      : '/education/exams?student=$studentId';
  static String educationSubject(String id, {int? term}) => term == null
      ? '/education/subjects/$id'
      : '/education/subjects/$id?term=$term';
  static String educationChild(String id) => '/education/children/$id';
  static String lesson(String id) => '/education/lessons/$id';
  static String lessonPart(String id, int index) =>
      '/education/lessons/$id/parts/$index';
  static String lessonCompleted(String id) =>
      '/education/lessons/$id/completed';
  static String lessonComments(String id) => '/education/lessons/$id/comments';
  static String lessonReplies(String id, String commentId) =>
      '/education/lessons/$id/comments/$commentId';

  static const calendar = '/calendar';
}
