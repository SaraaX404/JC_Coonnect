import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/widgets/jc_system_state.dart';
import 'package:jc_connect_app/src/features/auth/domain/login_result.dart';
import 'package:jc_connect_app/src/features/auth/presentation/login_screen.dart';
import 'package:jc_connect_app/src/features/auth/presentation/mfa_screen.dart';
import 'package:jc_connect_app/src/features/auth/presentation/reset_password_screen.dart';
import 'package:jc_connect_app/src/features/auth/presentation/welcome_screen.dart';
import 'package:jc_connect_app/src/features/calendar/presentation/my_calendar_screen.dart';
import 'package:jc_connect_app/src/features/home/presentation/home_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/child_overview_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_search_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/exam_timetable_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/lesson_comments_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/lesson_completed_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/lesson_part_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/lesson_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/subject_picker_screen.dart';
import 'package:jc_connect_app/src/features/education/presentation/subject_screen.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_comments_screen.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_detail_screen.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_donation_screen.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_participants_screen.dart';
import 'package:jc_connect_app/src/features/events/presentation/events_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/domain/sign_up_data.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/account_details_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/guardian_details_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/old_boy_details_flow_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/parent_details_flow_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/review_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/sign_up_role_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/student_details_flow_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/submitted_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/teacher_details_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/terms_screen.dart';
import 'package:jc_connect_app/src/features/onboarding/presentation/verify_email_screen.dart';
import 'package:material_ui/material_ui.dart';

/// [sessionExpired] (from `sessionExpiredProvider`) sends every route to
/// "Session expired" once the server refuses the refresh token.
GoRouter createRouter({ValueNotifier<bool>? sessionExpired}) => GoRouter(
  refreshListenable: sessionExpired,
  redirect: (_, state) =>
      sessionExpired?.value == true &&
          state.matchedLocation != Routes.sessionExpired
      ? Routes.sessionExpired
      : null,
  routes: [
    GoRoute(
      path: Routes.welcome,
      builder: (_, _) => const WelcomeScreen(),
    ),
    GoRoute(path: Routes.login, builder: (_, _) => const LoginScreen()),
    GoRoute(
      path: Routes.loginVerify,
      // The challenge comes from the login call; a cold deep link has none.
      redirect: (_, state) =>
          state.extra is LoginNeedsCode ? null : Routes.login,
      builder: (_, state) => MfaScreen(login: state.extra! as LoginNeedsCode),
    ),
    GoRoute(
      path: Routes.sessionExpired,
      builder: (context, _) => JcSystemState(
        kind: JcSystemStateKind.sessionExpired,
        onAction: () {
          sessionExpired?.value = false;
          context.go(Routes.login);
        },
      ),
    ),
    GoRoute(
      path: Routes.resetPassword,
      builder: (_, _) => const ResetPasswordScreen(),
    ),
    GoRoute(
      path: Routes.signUp,
      builder: (_, state) => SignUpRoleScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpAccount,
      builder: (_, state) => AccountDetailsScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpVerify,
      builder: (_, state) => VerifyEmailScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpStudent,
      builder: (_, state) => StudentDetailsFlowScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpGuardians,
      builder: (_, state) => GuardianDetailsScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpParent,
      builder: (_, state) => ParentDetailsFlowScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpTeacher,
      builder: (_, state) => TeacherDetailsScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpOldBoy,
      builder: (_, state) => OldBoyDetailsFlowScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpTerms,
      builder: (_, state) => TermsScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpReview,
      builder: (_, state) => ReviewScreen(data: _signUpData(state)),
    ),
    GoRoute(
      path: Routes.signUpSubmitted,
      builder: (_, state) => SubmittedScreen(
        submittedAt: _signUpData(state).submittedAt ?? DateTime.now(),
      ),
    ),
    GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
    GoRoute(path: Routes.events, builder: (_, _) => const EventsScreen()),
    GoRoute(
      path: '${Routes.events}/:id',
      builder: (_, state) => EventDetailScreen(id: _id(state)),
    ),
    GoRoute(
      path: '${Routes.events}/:id/donate',
      builder: (_, state) => EventDonationScreen(id: _id(state)),
    ),
    GoRoute(
      path: '${Routes.events}/:id/participants',
      builder: (_, state) => EventParticipantsScreen(id: _id(state)),
    ),
    GoRoute(
      path: '${Routes.events}/:id/comments',
      builder: (_, state) => EventCommentsScreen(id: _id(state)),
    ),
    GoRoute(
      path: Routes.education,
      builder: (_, _) => const EducationScreen(),
    ),
    GoRoute(
      path: Routes.educationChooseSubjects,
      builder: (_, _) => const SubjectPickerScreen(firstTime: true),
    ),
    GoRoute(
      path: Routes.educationMySubjects,
      builder: (_, _) => const SubjectPickerScreen(),
    ),
    GoRoute(
      path: '/education/search',
      builder: (_, state) => EducationSearchScreen(
        openFilters: state.uri.queryParameters['filters'] == '1',
      ),
    ),
    GoRoute(
      path: '/education/exams',
      builder: (_, state) =>
          ExamTimetableScreen(studentId: state.uri.queryParameters['student']),
    ),
    GoRoute(
      path: '/education/subjects/:id',
      builder: (_, state) => SubjectScreen(
        id: _id(state),
        term: int.tryParse(state.uri.queryParameters['term'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/education/children/:id',
      builder: (_, state) => ChildOverviewScreen(id: _id(state)),
    ),
    GoRoute(
      path: '/education/lessons/:id',
      builder: (_, state) => LessonScreen(id: _id(state)),
    ),
    GoRoute(
      path: '/education/lessons/:id/parts/:index',
      builder: (_, state) => LessonPartScreen(
        id: _id(state),
        index: int.parse(state.pathParameters['index']!),
      ),
    ),
    GoRoute(
      path: '/education/lessons/:id/completed',
      builder: (_, state) => LessonCompletedScreen(id: _id(state)),
    ),
    GoRoute(
      path: '/education/lessons/:id/comments',
      builder: (_, state) => LessonCommentsScreen(id: _id(state)),
    ),
    GoRoute(
      path: '/education/lessons/:id/comments/:commentId',
      builder: (_, state) => LessonCommentsScreen(
        id: _id(state),
        parentId: state.pathParameters['commentId'],
      ),
    ),
    GoRoute(
      path: Routes.calendar,
      builder: (_, _) => const MyCalendarScreen(),
    ),
  ],
);

// shortcut: the sign-up draft rides in `extra`, so a cold deep link into the
// middle of the flow starts with empty data. A Riverpod sign-up controller
// replaces this.
SignUpData _signUpData(GoRouterState state) =>
    state.extra as SignUpData? ?? SignUpData();

String _id(GoRouterState state) => state.pathParameters['id']!;
