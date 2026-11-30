import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// App name: launcher, task switcher and window title.
  ///
  /// In en, this message translates to:
  /// **'JC Connect'**
  String get appName;

  /// Optional details accordion: later help.
  ///
  /// In en, this message translates to:
  /// **'You can add these details after your account is approved.'**
  String get accordionLaterHelp;

  /// Account details screen: confirm password label.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get accountConfirmPasswordLabel;

  /// Account details screen: description.
  ///
  /// In en, this message translates to:
  /// **'Use an email you check often. We’ll send a code to verify it.'**
  String get accountDescription;

  /// Account details screen: email hint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get accountEmailHint;

  /// Account details screen: the email already belongs to a member (409 email_exists).
  ///
  /// In en, this message translates to:
  /// **'Email already in use. Log in or try another.'**
  String get accountEmailTaken;

  /// Account details screen: full name hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Kemar Brown'**
  String get accountFullNameHint;

  /// Account details screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get accountHeading;

  /// Account details screen: password help.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, with an uppercase letter, a number and a symbol.'**
  String get accountPasswordHelp;

  /// Account details screen: phone label.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get accountPhoneLabel;

  /// Account details screen: required fields message.
  ///
  /// In en, this message translates to:
  /// **'Complete the required fields to continue.'**
  String get accountRequiredFieldsMessage;

  /// Account details screen: title.
  ///
  /// In en, this message translates to:
  /// **'Account details'**
  String get accountTitle;

  /// My calendar screen: status on a sport card.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get calendarAssigned;

  /// My calendar screen: empty day button that opens events.
  ///
  /// In en, this message translates to:
  /// **'Browse events'**
  String get calendarBrowseEvents;

  /// My calendar screen: filter chip showing every kind.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get calendarFilterAll;

  /// My calendar screen: status on an event card.
  ///
  /// In en, this message translates to:
  /// **'Going'**
  String get calendarGoing;

  /// My calendar screen: how many items a day has.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String calendarItems(int count);

  /// My calendar screen: status on a club card.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get calendarJoined;

  /// My calendar screen: filter chip and legend: meetings of clubs the user is in.
  ///
  /// In en, this message translates to:
  /// **'Clubs'**
  String get calendarKindClubs;

  /// My calendar screen: filter chip and legend: events the user joined.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get calendarKindEvents;

  /// My calendar screen: filter chip and legend: sport fixtures the user is assigned to.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get calendarKindSport;

  /// My calendar screen: tooltip of the arrow to the next week or month.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get calendarNext;

  /// My calendar screen: empty day text.
  ///
  /// In en, this message translates to:
  /// **'You have no events, sport fixtures or club meetings on this day.'**
  String get calendarNothingBody;

  /// My calendar screen: empty day heading.
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled'**
  String get calendarNothingHeading;

  /// My calendar screen: people going to an event.
  ///
  /// In en, this message translates to:
  /// **'+{count} going'**
  String calendarPeopleGoing(int count);

  /// My calendar screen: members of a club.
  ///
  /// In en, this message translates to:
  /// **'+{count} members'**
  String calendarPeopleMembers(int count);

  /// My calendar screen: players in a sport squad.
  ///
  /// In en, this message translates to:
  /// **'{count} in squad'**
  String calendarPeopleSquad(int count);

  /// My calendar screen: tooltip of the arrow to the previous week or month.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get calendarPrevious;

  /// My calendar screen: accessibility label of the handle that expands the week to a month.
  ///
  /// In en, this message translates to:
  /// **'Show month'**
  String get calendarShowMonth;

  /// My calendar screen: accessibility label of the handle that collapses the month to a week.
  ///
  /// In en, this message translates to:
  /// **'Show week'**
  String get calendarShowWeek;

  /// My calendar screen: when an item starts and ends.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String calendarTimeRange(DateTime start, DateTime end);

  /// My calendar screen: title.
  ///
  /// In en, this message translates to:
  /// **'My calendar'**
  String get calendarTitle;

  /// My calendar screen: week header when the week is in one month, like "Nov 16 – 22, 2026".
  ///
  /// In en, this message translates to:
  /// **'{start} – {endDay}, {year}'**
  String calendarWeekSameMonth(DateTime start, DateTime endDay, DateTime year);

  /// My calendar screen: week header when the week spans two months, like "Nov 29 – Dec 5, 2026".
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}, {year}'**
  String calendarWeekTwoMonths(DateTime start, DateTime end, DateTime year);

  /// Shared: academic track.
  ///
  /// In en, this message translates to:
  /// **'Academic track'**
  String get commonAcademicTrack;

  /// Shared: academic year.
  ///
  /// In en, this message translates to:
  /// **'Academic year'**
  String get commonAcademicYear;

  /// Shared: address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get commonAddress;

  /// Shared: address hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 12 Hope Road, Kingston 6'**
  String get commonAddressHint;

  /// Shared: back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// Shared: product name shown as the welcome and login heading.
  ///
  /// In en, this message translates to:
  /// **'JC CONNECT'**
  String get commonBrand;

  /// Shared: class.
  ///
  /// In en, this message translates to:
  /// **'Class'**
  String get commonClass;

  /// Shared: link that opens support.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get commonContactSupport;

  /// Shared: continue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// Shared: date of birth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get commonDateOfBirth;

  /// Shared: edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// Shared: email hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get commonEmailHint;

  /// Shared: email label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get commonEmailLabel;

  /// Shared: full name.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get commonFullName;

  /// Shared: full name example.
  ///
  /// In en, this message translates to:
  /// **'Kemar Brown'**
  String get commonFullNameExample;

  /// Shared: grade.
  ///
  /// In en, this message translates to:
  /// **'Grade'**
  String get commonGrade;

  /// Shared: graduation year.
  ///
  /// In en, this message translates to:
  /// **'Graduation year'**
  String get commonGraduationYear;

  /// Shared: tooltip of the eye button that hides a password again.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get commonHidePassword;

  /// Shared: house.
  ///
  /// In en, this message translates to:
  /// **'House'**
  String get commonHouse;

  /// Shared: location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get commonLocation;

  /// Shared: prompt before the contact support link.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get commonNeedHelp;

  /// Shared: optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get commonOptional;

  /// Shared: password label.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get commonPasswordLabel;

  /// Shared: phone field error when the number is not in international form.
  ///
  /// In en, this message translates to:
  /// **'Enter the number with its country code, like +1 876 555 0142.'**
  String get commonPhoneInvalid;

  /// Shared: proof of attendance.
  ///
  /// In en, this message translates to:
  /// **'Proof of attendance'**
  String get commonProofOfAttendance;

  /// Shared: relationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get commonRelationship;

  /// Shared: save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// Shared: school email.
  ///
  /// In en, this message translates to:
  /// **'School email'**
  String get commonSchoolEmail;

  /// Shared: footer on the code verification screens.
  ///
  /// In en, this message translates to:
  /// **'Jamaica College • True Blue Secure Access'**
  String get commonSecureFooter;

  /// Shared: message asking the user to pick a value for a field.
  ///
  /// In en, this message translates to:
  /// **'Select {field}'**
  String commonSelectField(String field);

  /// Shared: share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get commonShare;

  /// Shared: tooltip of the eye button that reveals a password.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get commonShowPassword;

  /// Shared: staff id.
  ///
  /// In en, this message translates to:
  /// **'Staff ID'**
  String get commonStaffId;

  /// Shared: progress through a multi-step flow.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String commonStepOfTotal(int step, int total);

  /// Shared: student id.
  ///
  /// In en, this message translates to:
  /// **'Student ID'**
  String get commonStudentId;

  /// Shared: confirmation after the support link is tapped.
  ///
  /// In en, this message translates to:
  /// **'Support request started.'**
  String get commonSupportMessage;

  /// Shared: tagline under the product name.
  ///
  /// In en, this message translates to:
  /// **'One College. One Community.'**
  String get commonTagline;

  /// Login and MFA: the server is rate limiting sign-in attempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a minute and try again.'**
  String get commonTooManyAttempts;

  /// Shared: your details.
  ///
  /// In en, this message translates to:
  /// **'Your details'**
  String get commonYourDetails;

  /// Event donation screen: amount hint.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get donationAmountHint;

  /// Event donation screen: choose amount.
  ///
  /// In en, this message translates to:
  /// **'Choose an amount'**
  String get donationChooseAmount;

  /// Event donation screen: thanks message.
  ///
  /// In en, this message translates to:
  /// **'We’re truly grateful for your support—it helps us continue making an impact through our events, sports, and education.'**
  String get donationThanksMessage;

  /// Event donation screen: title.
  ///
  /// In en, this message translates to:
  /// **'Donate to Event'**
  String get donationTitle;

  /// Education screen: change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get educationChange;

  /// Education screen: continue learning.
  ///
  /// In en, this message translates to:
  /// **'Continue learning'**
  String get educationContinueLearning;

  /// Education screen: exams.
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get educationExams;

  /// Education screen: grade setting.
  ///
  /// In en, this message translates to:
  /// **'Grade'**
  String get educationGradeSetting;

  /// Education screen: my subjects.
  ///
  /// In en, this message translates to:
  /// **'My subjects'**
  String get educationMySubjects;

  /// Education screen: subjects section header for a term.
  ///
  /// In en, this message translates to:
  /// **'My subjects · Term {term}'**
  String educationMySubjectsTerm(int term);

  /// Education screen: search hint.
  ///
  /// In en, this message translates to:
  /// **'Search lessons, subjects…'**
  String get educationSearchHint;

  /// Education screen: settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get educationSettings;

  /// Education screen: school term filter chip.
  ///
  /// In en, this message translates to:
  /// **'Term {number}'**
  String educationTerm(int number);

  /// Education screen: title.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get educationTitle;

  /// Education screen: view timetable.
  ///
  /// In en, this message translates to:
  /// **'View timetable ›'**
  String get educationViewTimetable;

  /// Event list card: rsvp.
  ///
  /// In en, this message translates to:
  /// **'RSVP'**
  String get eventCardRsvp;

  /// Event detail screen: about.
  ///
  /// In en, this message translates to:
  /// **'About this event'**
  String get eventDetailAbout;

  /// Event detail screen: add comment.
  ///
  /// In en, this message translates to:
  /// **'Add a comment…'**
  String get eventDetailAddComment;

  /// Event detail screen: add to calendar.
  ///
  /// In en, this message translates to:
  /// **'Add to Calendar'**
  String get eventDetailAddToCalendar;

  /// Event detail screen: are you going.
  ///
  /// In en, this message translates to:
  /// **'Are you going?'**
  String get eventDetailAreYouGoing;

  /// Event detail screen: comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get eventDetailComments;

  /// Event detail screen: community booster.
  ///
  /// In en, this message translates to:
  /// **'Community booster'**
  String get eventDetailCommunityBooster;

  /// Event detail screen: date time.
  ///
  /// In en, this message translates to:
  /// **'Date & time'**
  String get eventDetailDateTime;

  /// Event detail screen: event date and time.
  ///
  /// In en, this message translates to:
  /// **'{date} · {time}'**
  String eventDetailDateTimeValue(String date, String time);

  /// Event detail screen: donate.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get eventDetailDonate;

  /// Event detail screen: how much of the fundraising goal is met.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Funded'**
  String eventDetailFunded(int percent);

  /// Event detail screen: fundraising goal, already formatted.
  ///
  /// In en, this message translates to:
  /// **'{amount} goal'**
  String eventDetailGoal(String amount);

  /// Event detail screen: help fund.
  ///
  /// In en, this message translates to:
  /// **'Help Fund This Event'**
  String get eventDetailHelpFund;

  /// Event detail screen: join now.
  ///
  /// In en, this message translates to:
  /// **'Join Now'**
  String get eventDetailJoinNow;

  /// Event detail screen: just now.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get eventDetailJustNow;

  /// Event detail screen: open to all.
  ///
  /// In en, this message translates to:
  /// **'● Open to All'**
  String get eventDetailOpenToAll;

  /// Event detail screen: organizer.
  ///
  /// In en, this message translates to:
  /// **'Organizer'**
  String get eventDetailOrganizer;

  /// Event detail screen: money raised so far, already formatted.
  ///
  /// In en, this message translates to:
  /// **'{amount} raised'**
  String eventDetailRaised(String amount);

  /// Event detail screen: reactions.
  ///
  /// In en, this message translates to:
  /// **'Reactions'**
  String get eventDetailReactions;

  /// Event detail screen: see all.
  ///
  /// In en, this message translates to:
  /// **'See all  ›'**
  String get eventDetailSeeAll;

  /// Event detail screen: title.
  ///
  /// In en, this message translates to:
  /// **'Event details'**
  String get eventDetailTitle;

  /// Event detail screen: youre going.
  ///
  /// In en, this message translates to:
  /// **'You’re going'**
  String get eventDetailYoureGoing;

  /// Events screen: filter option that shows every category.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get eventsAllCategories;

  /// Events screen: calendar view.
  ///
  /// In en, this message translates to:
  /// **'Calendar view'**
  String get eventsCalendarView;

  /// Events screen: number of events in the list.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Event} other{{count} Events}}'**
  String eventsCount(int count);

  /// Events screen: empty title.
  ///
  /// In en, this message translates to:
  /// **'No events found'**
  String get eventsEmptyTitle;

  /// Events screen: filter title.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get eventsFilterTitle;

  /// Events screen: search hint.
  ///
  /// In en, this message translates to:
  /// **'Search events'**
  String get eventsSearchHint;

  /// Events screen: this week.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get eventsThisWeek;

  /// Events screen: title.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get eventsTitle;

  /// Proof upload field: help.
  ///
  /// In en, this message translates to:
  /// **'PDF, JPG or PNG, up to 5 MB.'**
  String get fileFieldHelp;

  /// Proof upload field: marked message.
  ///
  /// In en, this message translates to:
  /// **'Proof marked for upload.'**
  String get fileFieldMarkedMessage;

  /// Proof upload field: no file.
  ///
  /// In en, this message translates to:
  /// **'No file chosen'**
  String get fileFieldNoFile;

  /// Proof upload field: selected.
  ///
  /// In en, this message translates to:
  /// **'Proof selected'**
  String get fileFieldSelected;

  /// Proof upload field: upload.
  ///
  /// In en, this message translates to:
  /// **'Upload proof'**
  String get fileFieldUpload;

  /// Guardian details screen (student sign-up): button that saves this guardian and opens a form for one more.
  ///
  /// In en, this message translates to:
  /// **'Add another guardian'**
  String get guardianAddAnother;

  /// Guardian details screen (student sign-up): description under the heading.
  ///
  /// In en, this message translates to:
  /// **'We’ll invite them to JC Connect so they can follow your school life.'**
  String get guardianDescription;

  /// Guardian details screen (student sign-up): helper under the email field.
  ///
  /// In en, this message translates to:
  /// **'We’ll send them an invite to join.'**
  String get guardianEmailHelp;

  /// Guardian details screen (student sign-up): email placeholder.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get guardianEmailHint;

  /// Guardian details screen (student sign-up): email label.
  ///
  /// In en, this message translates to:
  /// **'Guardian’s email'**
  String get guardianEmailLabel;

  /// Guardian details screen (student sign-up): full name placeholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. Andrea Brown'**
  String get guardianFullNameHint;

  /// Guardian details screen (student sign-up): full name label.
  ///
  /// In en, this message translates to:
  /// **'Guardian’s full name'**
  String get guardianFullNameLabel;

  /// Guardian details screen (student sign-up): heading.
  ///
  /// In en, this message translates to:
  /// **'Parent or guardian'**
  String get guardianHeading;

  /// Guardian details screen (student sign-up): title of one guardian's card or form.
  ///
  /// In en, this message translates to:
  /// **'Guardian {number}'**
  String guardianNumber(int number);

  /// Guardian details screen (student sign-up): error when the student enters their own email.
  ///
  /// In en, this message translates to:
  /// **'This is your email. Enter your guardian’s email.'**
  String get guardianOwnEmail;

  /// Guardian details screen (student sign-up): phone placeholder.
  ///
  /// In en, this message translates to:
  /// **'+1 876 000 0000'**
  String get guardianPhoneHint;

  /// Guardian details screen (student sign-up): phone label.
  ///
  /// In en, this message translates to:
  /// **'Guardian’s phone number'**
  String get guardianPhoneLabel;

  /// Guardian details screen (student sign-up): removes the guardian form being filled in.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get guardianRemove;

  /// Guardian details screen (student sign-up): progress bar label.
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get guardianTitle;

  /// Home screen: link from upcoming events to My calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get homeCalendarLink;

  /// Home screen: tooltip of the calendar button in the header.
  ///
  /// In en, this message translates to:
  /// **'My calendar'**
  String get homeCalendarTooltip;

  /// Home screen: year the school was founded, next to its name.
  ///
  /// In en, this message translates to:
  /// **'Est. 1789'**
  String get homeEstablished;

  /// Home screen: section heading.
  ///
  /// In en, this message translates to:
  /// **'Latest news'**
  String get homeLatestNews;

  /// Home screen: tooltip of the bell button in the header.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get homeNotificationsTooltip;

  /// Home screen: school name above the greeting.
  ///
  /// In en, this message translates to:
  /// **'JAMAICA COLLEGE'**
  String get homeSchoolName;

  /// Home screen: link to every news item.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// Home screen: tile for the alumni network.
  ///
  /// In en, this message translates to:
  /// **'Alumni Connect'**
  String get homeTileAlumni;

  /// Home screen: tile for donations.
  ///
  /// In en, this message translates to:
  /// **'Donations'**
  String get homeTileDonations;

  /// Home screen: tile that opens education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get homeTileEducation;

  /// Home screen: tile that opens events.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get homeTileEvents;

  /// Home screen: tile for the school shop.
  ///
  /// In en, this message translates to:
  /// **'Merchandise'**
  String get homeTileMerchandise;

  /// Home screen: tile for school payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get homeTilePayments;

  /// Home screen: section heading.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events'**
  String get homeUpcomingEvents;

  /// Home screen: greeting with the member’s first name.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, {name}'**
  String homeWelcome(String name);

  /// Lesson overview screen: about.
  ///
  /// In en, this message translates to:
  /// **'About this lesson'**
  String get lessonAbout;

  /// Lesson overview screen: auto completes.
  ///
  /// In en, this message translates to:
  /// **'Auto-completes when you finish all parts'**
  String get lessonAutoCompletes;

  /// Lesson overview screen: content.
  ///
  /// In en, this message translates to:
  /// **'Lesson content'**
  String get lessonContent;

  /// Lesson overview screen: title.
  ///
  /// In en, this message translates to:
  /// **'Lesson'**
  String get lessonTitle;

  /// Lesson overview screen: your progress.
  ///
  /// In en, this message translates to:
  /// **'Your progress'**
  String get lessonYourProgress;

  /// Login screen: apple selected message.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in selected.'**
  String get loginAppleSelectedMessage;

  /// Login screen: button that signs the user in.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginButton;

  /// Login: heading of the sheet shown when the account belongs to several schools.
  ///
  /// In en, this message translates to:
  /// **'Choose your school'**
  String get loginChooseSchool;

  /// Login screen: continue with apple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get loginContinueWithApple;

  /// Login screen: continue with google.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get loginContinueWithGoogle;

  /// Login screen: error when the email is empty or not an email address.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email, like name@example.com.'**
  String get loginEmailInvalid;

  /// Login screen: forgot password.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get loginForgotPassword;

  /// Login screen: google selected message.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in selected.'**
  String get loginGoogleSelectedMessage;

  /// Login screen: wrong email or password (Figma Login / Incorrect Credentials).
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password. Try again or reset it.'**
  String get loginIncorrectCredentials;

  /// Login screen: no account prompt.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get loginNoAccountPrompt;

  /// Login screen: the account has no active membership or no mobile access.
  ///
  /// In en, this message translates to:
  /// **'This account can’t sign in to the app. Contact your school.'**
  String get loginNotAllowed;

  /// Login screen: or continue with.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get loginOrContinueWith;

  /// Login screen: error when the password is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordRequired;

  /// Login screen: sign up link.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get loginSignUpLink;

  /// MFA screen: subtitle when entering the authenticator app code.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from\nyour authenticator app'**
  String get mfaAppPrompt;

  /// MFA screen: confirmation right after a new code was sent.
  ///
  /// In en, this message translates to:
  /// **'Code sent'**
  String get mfaCodeSent;

  /// MFA screen: error when fewer than six digits were entered.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code.'**
  String get mfaEnterCode;

  /// MFA screen: error when the recovery code field is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter a recovery code.'**
  String get mfaEnterRecoveryCode;

  /// MFA screen: prompt before the link that switches back to the authenticator code.
  ///
  /// In en, this message translates to:
  /// **'Have your phone?'**
  String get mfaHaveAppPrompt;

  /// MFA screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Verify your identity'**
  String get mfaHeading;

  /// MFA screen: error for a wrong code.
  ///
  /// In en, this message translates to:
  /// **'That code isn’t right. Check it and try again.'**
  String get mfaIncorrectCode;

  /// MFA screen: prompt before the link that switches to a recovery code.
  ///
  /// In en, this message translates to:
  /// **'Lost your phone?'**
  String get mfaLostPhonePrompt;

  /// MFA screen: prompt before the resend link.
  ///
  /// In en, this message translates to:
  /// **'Didn’t receive the code?'**
  String get mfaNoCodePrompt;

  /// MFA screen: label of the recovery code field.
  ///
  /// In en, this message translates to:
  /// **'Recovery code'**
  String get mfaRecoveryCodeLabel;

  /// MFA screen: subtitle when entering a recovery code.
  ///
  /// In en, this message translates to:
  /// **'Enter one of the recovery codes\nyou saved when you set up 2FA'**
  String get mfaRecoveryPrompt;

  /// MFA screen: link that sends a new code.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get mfaResend;

  /// MFA screen: wait before another resend is allowed.
  ///
  /// In en, this message translates to:
  /// **'{seconds, plural, =1{You can resend a code in 1 second.} other{You can resend a code in {seconds} seconds.}}'**
  String mfaResendCooldown(int seconds);

  /// MFA screen: where the code went; the email is masked (m***@jc.edu.jm).
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to\nyour email {email}'**
  String mfaSentTo(String email);

  /// MFA screen: link that switches back to the authenticator code.
  ///
  /// In en, this message translates to:
  /// **'Use authenticator app'**
  String get mfaUseAppLink;

  /// MFA screen: link that switches to entering a recovery code.
  ///
  /// In en, this message translates to:
  /// **'Use a recovery code'**
  String get mfaUseRecoveryLink;

  /// MFA screen: button that checks the code and signs in.
  ///
  /// In en, this message translates to:
  /// **'Verify and log in'**
  String get mfaVerifyButton;

  /// Bottom navigation: chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get navChat;

  /// Bottom navigation: feed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get navFeed;

  /// Bottom navigation: home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Bottom navigation: profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// Bottom navigation: sport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get navSport;

  /// Old Boy details screen: career.
  ///
  /// In en, this message translates to:
  /// **'Career'**
  String get oldBoyCareer;

  /// Old Boy details screen: career description.
  ///
  /// In en, this message translates to:
  /// **'What you do today'**
  String get oldBoyCareerDescription;

  /// Old Boy details screen: clubs.
  ///
  /// In en, this message translates to:
  /// **'Clubs and sports'**
  String get oldBoyClubs;

  /// Old Boy details screen: clubs description.
  ///
  /// In en, this message translates to:
  /// **'Teams and clubs you were part of'**
  String get oldBoyClubsDescription;

  /// Old Boy details screen: description.
  ///
  /// In en, this message translates to:
  /// **'Help us confirm you’re an Old Boy of Jamaica College.'**
  String get oldBoyDescription;

  /// Old Boy details screen: former student id.
  ///
  /// In en, this message translates to:
  /// **'Former student ID (optional)'**
  String get oldBoyFormerStudentId;

  /// Old Boy details screen: former student id help.
  ///
  /// In en, this message translates to:
  /// **'Speeds up verification if you have it.'**
  String get oldBoyFormerStudentIdHelp;

  /// Old Boy details screen: former student id hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. JC-2010-0000'**
  String get oldBoyFormerStudentIdHint;

  /// Old Boy details screen: giving back.
  ///
  /// In en, this message translates to:
  /// **'Giving back'**
  String get oldBoyGivingBack;

  /// Old Boy details screen: giving back description.
  ///
  /// In en, this message translates to:
  /// **'Mentorship, scholarships and events'**
  String get oldBoyGivingBackDescription;

  /// Old Boy details screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Your JC years'**
  String get oldBoyHeading;

  /// Old Boy details screen: last grade.
  ///
  /// In en, this message translates to:
  /// **'Last grade completed'**
  String get oldBoyLastGrade;

  /// Old Boy details screen: leadership.
  ///
  /// In en, this message translates to:
  /// **'Leadership'**
  String get oldBoyLeadership;

  /// Old Boy details screen: leadership description.
  ///
  /// In en, this message translates to:
  /// **'Roles you held at JC'**
  String get oldBoyLeadershipDescription;

  /// Old Boy details screen: profile help.
  ///
  /// In en, this message translates to:
  /// **'You can add or change these later in your profile.'**
  String get oldBoyProfileHelp;

  /// Old Boy details screen: profile title.
  ///
  /// In en, this message translates to:
  /// **'Your Old Boy profile (optional)'**
  String get oldBoyProfileTitle;

  /// Old Boy details screen: select grade.
  ///
  /// In en, this message translates to:
  /// **'Select grade'**
  String get oldBoySelectGrade;

  /// Old Boy details screen: select house.
  ///
  /// In en, this message translates to:
  /// **'Select your house'**
  String get oldBoySelectHouse;

  /// Old Boy details screen: select year.
  ///
  /// In en, this message translates to:
  /// **'Select year'**
  String get oldBoySelectYear;

  /// Parent details screen: add another son.
  ///
  /// In en, this message translates to:
  /// **'Add another son'**
  String get parentAddAnotherSon;

  /// Parent details screen: another son name.
  ///
  /// In en, this message translates to:
  /// **'Another son’s name'**
  String get parentAnotherSonName;

  /// Parent details screen: description.
  ///
  /// In en, this message translates to:
  /// **'Link your account to your son so you can follow his school life.'**
  String get parentDescription;

  /// Parent details screen: father.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get parentFather;

  /// Parent details screen: guardian.
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get parentGuardian;

  /// Parent details screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Your son at JC'**
  String get parentHeading;

  /// Parent details screen: the son’s ID and name don’t match the school register.
  ///
  /// In en, this message translates to:
  /// **'This ID doesn’t match the name. Check and try again.'**
  String get parentIdNoMatch;

  /// Parent details screen: mother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get parentMother;

  /// Parent details screen: remove another son.
  ///
  /// In en, this message translates to:
  /// **'Remove another son'**
  String get parentRemoveAnotherSon;

  /// Parent details screen: select relationship.
  ///
  /// In en, this message translates to:
  /// **'Select relationship'**
  String get parentSelectRelationship;

  /// Parent details screen: son name.
  ///
  /// In en, this message translates to:
  /// **'Son’s full name'**
  String get parentSonName;

  /// Parent details screen: son student id.
  ///
  /// In en, this message translates to:
  /// **'Son’s student ID'**
  String get parentSonStudentId;

  /// Parent details screen: son student id help.
  ///
  /// In en, this message translates to:
  /// **'Ask your son or check his report card.'**
  String get parentSonStudentIdHelp;

  /// Parent details screen: son student id hint.
  ///
  /// In en, this message translates to:
  /// **'JC-2026-4815'**
  String get parentSonStudentIdHint;

  /// Reset password screen: description.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we’ll send you a reset link.'**
  String get resetPasswordDescription;

  /// Reset password screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetPasswordHeading;

  /// Reset password screen: send button.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get resetPasswordSendButton;

  /// Reset password screen: sent message.
  ///
  /// In en, this message translates to:
  /// **'Reset link requested.'**
  String get resetPasswordSentMessage;

  /// Reset password screen: title.
  ///
  /// In en, this message translates to:
  /// **'Password reset'**
  String get resetPasswordTitle;

  /// Review screen: account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get reviewAccount;

  /// Review screen: another son.
  ///
  /// In en, this message translates to:
  /// **'Another son'**
  String get reviewAnotherSon;

  /// Review screen: description.
  ///
  /// In en, this message translates to:
  /// **'Check your details before we send them to the school for approval.'**
  String get reviewDescription;

  /// Review screen: former student id.
  ///
  /// In en, this message translates to:
  /// **'Former student ID'**
  String get reviewFormerStudentId;

  /// Review screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Review and submit'**
  String get reviewHeading;

  /// Review screen: last grade.
  ///
  /// In en, this message translates to:
  /// **'Last grade'**
  String get reviewLastGrade;

  /// Review screen: role name used when no role was chosen.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get reviewMember;

  /// Review screen: the server refused the application (400).
  ///
  /// In en, this message translates to:
  /// **'Some details weren’t accepted. Go back and check them.'**
  String get reviewNotAccepted;

  /// Review screen: not selected.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get reviewNotSelected;

  /// Review screen: phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get reviewPhone;

  /// Review screen: the phone already belongs to a member (409 phone_exists).
  ///
  /// In en, this message translates to:
  /// **'Phone number already in use. Log in or try another.'**
  String get reviewPhoneTaken;

  /// Review screen: ready.
  ///
  /// In en, this message translates to:
  /// **'Ready for review'**
  String get reviewReady;

  /// Review screen: role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get reviewRole;

  /// Review screen: title of the role-specific summary card.
  ///
  /// In en, this message translates to:
  /// **'{role} details'**
  String reviewRoleDetails(String role);

  /// Review screen: selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get reviewSelected;

  /// Review screen: son.
  ///
  /// In en, this message translates to:
  /// **'Son'**
  String get reviewSon;

  /// Review screen: status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get reviewStatus;

  /// Review screen: submit.
  ///
  /// In en, this message translates to:
  /// **'Submit application'**
  String get reviewSubmit;

  /// Review screen: title.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewTitle;

  /// Role name: alumnus of the college.
  ///
  /// In en, this message translates to:
  /// **'Old Boy'**
  String get roleOldBoy;

  /// Sign-up role option: Old Boy description.
  ///
  /// In en, this message translates to:
  /// **'I’m a JC alumnus'**
  String get roleOldBoyDescription;

  /// Role name: parent or guardian.
  ///
  /// In en, this message translates to:
  /// **'Parent or guardian'**
  String get roleParent;

  /// Sign-up role option: parent description.
  ///
  /// In en, this message translates to:
  /// **'I have a son at JC'**
  String get roleParentDescription;

  /// Role name: student.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get roleStudent;

  /// Sign-up role option: student description.
  ///
  /// In en, this message translates to:
  /// **'I’m currently enrolled at JC'**
  String get roleStudentDescription;

  /// Role name: teacher or coach.
  ///
  /// In en, this message translates to:
  /// **'Teacher or coach'**
  String get roleTeacher;

  /// Sign-up role option: teacher description.
  ///
  /// In en, this message translates to:
  /// **'I teach or coach at Jamaica College'**
  String get roleTeacherDescription;

  /// Sign-up: the 30-minute sign-up token ran out; the user starts again from account details.
  ///
  /// In en, this message translates to:
  /// **'Your sign-up session expired. Verify your email again.'**
  String get signUpExpired;

  /// Sign-up role screen: description.
  ///
  /// In en, this message translates to:
  /// **'Tell us how you’re connected to Jamaica College.'**
  String get signUpRoleDescription;

  /// Sign-up role screen: have account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get signUpRoleHaveAccount;

  /// Sign-up role screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Join JC Connect'**
  String get signUpRoleHeading;

  /// Sign-up role screen: log in.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get signUpRoleLogIn;

  /// Student details screen: date of birth hint.
  ///
  /// In en, this message translates to:
  /// **'DD / MM / YYYY'**
  String get studentDateOfBirthHint;

  /// Student details screen: date of birth error.
  ///
  /// In en, this message translates to:
  /// **'Enter a real date, like 14 / 03 / 2010.'**
  String get studentDateOfBirthInvalid;

  /// Student details screen: description.
  ///
  /// In en, this message translates to:
  /// **'We’ll match this with school records to confirm you’re a JC student.'**
  String get studentDescription;

  /// Student details screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Student details'**
  String get studentHeading;

  /// Student details screen: id help.
  ///
  /// In en, this message translates to:
  /// **'You’ll find this on your school ID card.'**
  String get studentIdHelp;

  /// Student details screen: id hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. JC-2026-0000'**
  String get studentIdHint;

  /// Student details screen: the ID is not on the school register.
  ///
  /// In en, this message translates to:
  /// **'Student ID not found. Check your school ID card.'**
  String get studentIdNotFound;

  /// Student details screen: select academic track.
  ///
  /// In en, this message translates to:
  /// **'Select academic track'**
  String get studentSelectAcademicTrack;

  /// Student details screen: select academic year.
  ///
  /// In en, this message translates to:
  /// **'Select academic year'**
  String get studentSelectAcademicYear;

  /// Student details screen: select class.
  ///
  /// In en, this message translates to:
  /// **'Select your class'**
  String get studentSelectClass;

  /// Student details screen: select grade.
  ///
  /// In en, this message translates to:
  /// **'Select your grade'**
  String get studentSelectGrade;

  /// Submitted screen: account status.
  ///
  /// In en, this message translates to:
  /// **'Account status'**
  String get submittedAccountStatus;

  /// Submitted screen: when the application was received.
  ///
  /// In en, this message translates to:
  /// **'{date} · {time}'**
  String submittedAt(DateTime date, DateTime time);

  /// Submitted screen: description.
  ///
  /// In en, this message translates to:
  /// **'Your account is being reviewed by the JC admin team.'**
  String get submittedDescription;

  /// Submitted screen: done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get submittedDone;

  /// Submitted screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Thanks, we’ve got your details'**
  String get submittedHeading;

  /// Submitted screen: in progress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get submittedInProgress;

  /// Submitted screen: keep posted.
  ///
  /// In en, this message translates to:
  /// **'We’ll keep you posted'**
  String get submittedKeepPosted;

  /// Submitted screen: keep posted description.
  ///
  /// In en, this message translates to:
  /// **'You’ll get an email and a notification as soon as there’s an update.'**
  String get submittedKeepPostedDescription;

  /// Submitted screen: ready description.
  ///
  /// In en, this message translates to:
  /// **'Full access to JC Connect'**
  String get submittedReadyDescription;

  /// Submitted screen: review time.
  ///
  /// In en, this message translates to:
  /// **'Usually 1 to 2 business days'**
  String get submittedReviewTime;

  /// Submitted screen: step ready.
  ///
  /// In en, this message translates to:
  /// **'Account ready'**
  String get submittedStepReady;

  /// Submitted screen: step review.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get submittedStepReview;

  /// Submitted screen: step submitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get submittedStepSubmitted;

  /// Submitted screen: upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get submittedUpcoming;

  /// System screen: maintenance retry button.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get systemCheckAgain;

  /// System screen: session expired button.
  ///
  /// In en, this message translates to:
  /// **'Log in again'**
  String get systemLogInAgain;

  /// System screen: scheduled maintenance, message with the end time.
  ///
  /// In en, this message translates to:
  /// **'JC Connect is down for scheduled maintenance. We expect to be back by {time}.'**
  String systemMaintenanceMessage(String time);

  /// System screen: scheduled maintenance, heading.
  ///
  /// In en, this message translates to:
  /// **'Under maintenance'**
  String get systemMaintenanceTitle;

  /// System screen: no internet connection, message.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get systemOfflineMessage;

  /// System screen: no internet connection, heading.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get systemOfflineTitle;

  /// System screen: server unreachable, message.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t connect to our servers. Try again in a few moments.'**
  String get systemServerErrorMessage;

  /// System screen: server unreachable, heading.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get systemServerErrorTitle;

  /// System screen: signed out after inactivity, message.
  ///
  /// In en, this message translates to:
  /// **'For your security, we logged you out after a period of inactivity.'**
  String get systemSessionExpiredMessage;

  /// System screen: signed out after inactivity, heading.
  ///
  /// In en, this message translates to:
  /// **'Session expired'**
  String get systemSessionExpiredTitle;

  /// System screen: retry button.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get systemTryAgain;

  /// Teacher details screen: coach option.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get teacherCoach;

  /// Teacher details screen: coach description.
  ///
  /// In en, this message translates to:
  /// **'I coach a sports team'**
  String get teacherCoachDescription;

  /// Teacher details screen: description.
  ///
  /// In en, this message translates to:
  /// **'We’ll confirm your role with the school administration.'**
  String get teacherDescription;

  /// Teacher details screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Teacher or coach details'**
  String get teacherHeading;

  /// Teacher details screen: pick one.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one. We’ll ask a few questions about each.'**
  String get teacherPickOne;

  /// Teacher details screen: chosen staff roles, shown on the review screen.
  ///
  /// In en, this message translates to:
  /// **'{role, select, teacher{Teacher} coach{Coach} both{Teacher and Coach} other{}}'**
  String teacherRoleSummary(String role);

  /// Teacher details screen: school email help.
  ///
  /// In en, this message translates to:
  /// **'Your @jc.edu.jm email speeds up approval.'**
  String get teacherSchoolEmailHelp;

  /// Teacher details screen: school email hint.
  ///
  /// In en, this message translates to:
  /// **'name@jc.edu.jm'**
  String get teacherSchoolEmailHint;

  /// Teacher details screen: select all.
  ///
  /// In en, this message translates to:
  /// **'Select all that apply'**
  String get teacherSelectAll;

  /// Teacher details screen: staff id help.
  ///
  /// In en, this message translates to:
  /// **'Your JC employee number.'**
  String get teacherStaffIdHelp;

  /// Teacher details screen: staff id hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. JC-STF-0000'**
  String get teacherStaffIdHint;

  /// Teacher details screen: teacher option.
  ///
  /// In en, this message translates to:
  /// **'Teacher'**
  String get teacherTeacher;

  /// Teacher details screen: teacher description.
  ///
  /// In en, this message translates to:
  /// **'I teach subjects and classes'**
  String get teacherTeacherDescription;

  /// Teacher details screen: what do you do.
  ///
  /// In en, this message translates to:
  /// **'What do you do at JC?'**
  String get teacherWhatDoYouDo;

  /// Terms screen: agree button.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get termsAgreeButton;

  /// Terms screen: agree privacy.
  ///
  /// In en, this message translates to:
  /// **'I agree to the Privacy Policy and how my collegiate data is stored and utilized'**
  String get termsAgreePrivacy;

  /// Terms screen: agree terms.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the Terms of Use'**
  String get termsAgreeTerms;

  /// Terms screen: conduct body.
  ///
  /// In en, this message translates to:
  /// **'In adherence to the motto “For Ever Upwards” members pledge respect, integrity, and good faith.'**
  String get termsConductBody;

  /// Terms screen: conduct title.
  ///
  /// In en, this message translates to:
  /// **'Community conduct and honor code'**
  String get termsConductTitle;

  /// Terms screen: description.
  ///
  /// In en, this message translates to:
  /// **'Please read how JC Connect works before you continue.'**
  String get termsDescription;

  /// Terms screen: donations body.
  ///
  /// In en, this message translates to:
  /// **'Contributions toward collegiate athletic sponsorships, campus restoration, and student bursary grants represent irrevocable settlements overseen by the Board of Trustees.'**
  String get termsDonationsBody;

  /// Terms screen: donations title.
  ///
  /// In en, this message translates to:
  /// **'Donations and bursary payments'**
  String get termsDonationsTitle;

  /// Terms screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Terms and privacy'**
  String get termsHeading;

  /// Terms screen: privacy body.
  ///
  /// In en, this message translates to:
  /// **'All member directories, graduation cohort numbers, and academic achievements are protected with multi-layer cryptographic authentication.'**
  String get termsPrivacyBody;

  /// Terms screen: privacy title.
  ///
  /// In en, this message translates to:
  /// **'Privacy and data safeguards'**
  String get termsPrivacyTitle;

  /// Terms screen: review body.
  ///
  /// In en, this message translates to:
  /// **'System moderators reserve the authority to verify cohort identity cards, inspect reported behavior, and temporarily restrict feed publishing.'**
  String get termsReviewBody;

  /// Terms screen: review later.
  ///
  /// In en, this message translates to:
  /// **'ⓘ  You can review these anytime in Settings'**
  String get termsReviewLater;

  /// Terms screen: review title.
  ///
  /// In en, this message translates to:
  /// **'Account review and auditing'**
  String get termsReviewTitle;

  /// Terms screen: title.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get termsTitle;

  /// Terms screen: using body.
  ///
  /// In en, this message translates to:
  /// **'JC Connect serves as the private collegiate and alumni assembly. Membership is restricted to verified students, faculty, staff, and Old Boys.'**
  String get termsUsingBody;

  /// Terms screen: using title.
  ///
  /// In en, this message translates to:
  /// **'Using the app'**
  String get termsUsingTitle;

  /// Verify email screen: button.
  ///
  /// In en, this message translates to:
  /// **'Verify email'**
  String get verifyEmailButton;

  /// Verify email screen: enter code.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code.'**
  String get verifyEmailEnterCode;

  /// Verify email screen: heading.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailHeading;

  /// Verify email screen: wrong or expired code.
  ///
  /// In en, this message translates to:
  /// **'That code isn’t right. Check it and try again.'**
  String get verifyEmailIncorrectCode;

  /// Verify email screen: no code prompt.
  ///
  /// In en, this message translates to:
  /// **'Didn’t receive the code?'**
  String get verifyEmailNoCodePrompt;

  /// Verify email screen: resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get verifyEmailResend;

  /// Verify email screen: resent message.
  ///
  /// In en, this message translates to:
  /// **'A new code has been sent.'**
  String get verifyEmailResentMessage;

  /// Verify email screen: where the code was sent.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to\n{email}'**
  String verifyEmailSentTo(String email);

  /// Welcome screen: footer.
  ///
  /// In en, this message translates to:
  /// **'Jamaica College • Founded 1789 • Kingston, JA'**
  String get welcomeFooter;

  /// Welcome screen: join button.
  ///
  /// In en, this message translates to:
  /// **'Join JC Connect'**
  String get welcomeJoinButton;

  /// Welcome screen: login button.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get welcomeLoginButton;

  /// Welcome screen: version.
  ///
  /// In en, this message translates to:
  /// **'v2.4.0 • True Blue Secure Connect'**
  String get welcomeVersion;

  /// Close button tooltip (toasts, sheets).
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// Cancel button.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// Yes button in confirm sheets.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No button in confirm sheets.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// Events search: leaves search and clears the field.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get eventsSearchCancel;

  /// Events: clears the search field (tooltip and empty state button).
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get eventsClearSearch;

  /// Search results header.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result for “{query}”} other{{count} results for “{query}”}}'**
  String eventsResultsFor(int count, String query);

  /// Events: search found nothing.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find anything for “{query}”. Try a different keyword or clear your filters.'**
  String eventsNoResultsMessage(String query);

  /// Events: filters found nothing.
  ///
  /// In en, this message translates to:
  /// **'No events match your filters'**
  String get eventsNoFilterMatchesTitle;

  /// Events: filters found nothing, message.
  ///
  /// In en, this message translates to:
  /// **'Try fewer filters or a different date.'**
  String get eventsNoFilterMatchesMessage;

  /// Events: clears the filters (empty state button).
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get eventsResetFilters;

  /// Events: nothing scheduled.
  ///
  /// In en, this message translates to:
  /// **'No upcoming events'**
  String get eventsNoUpcomingTitle;

  /// Events: nothing scheduled, message.
  ///
  /// In en, this message translates to:
  /// **'New events from the JC community will show up here.'**
  String get eventsNoUpcomingMessage;

  /// Events: list failed to load.
  ///
  /// In en, this message translates to:
  /// **'Can’t load events'**
  String get eventsLoadErrorTitle;

  /// Events: list failed to load, message.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get eventsLoadErrorMessage;

  /// Events list: section after "This week".
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get eventsLater;

  /// Events: active filters and how many events match, e.g. "Academic · This month — 2 events".
  ///
  /// In en, this message translates to:
  /// **'{filters} — {count, plural, =1{1 event} other{{count} events}}'**
  String eventsFilterSummary(String filters, int count);

  /// Events: clears every filter.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get eventsClearAll;

  /// Events: tooltip of the calendar button while the calendar shows.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get eventsListView;

  /// Event category group (chips, filter sheet, card label).
  ///
  /// In en, this message translates to:
  /// **'{group, select, sports{Sports} academic{Academic} arts_culture{Arts} community{Community} other{Other}}'**
  String eventsCategoryGroup(String group);

  /// Event card category, e.g. "Academic • STEM".
  ///
  /// In en, this message translates to:
  /// **'{group} • {category}'**
  String eventsCategoryLabel(String group, String category);

  /// Filter sheet date choice.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get eventsDateAnyTime;

  /// Filter sheet date choice.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get eventsDateThisMonth;

  /// Filter sheet date choice: opens the range picker.
  ///
  /// In en, this message translates to:
  /// **'Pick a date range…'**
  String get eventsDatePickRange;

  /// Filter sheet: the picked date range.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String eventsDateRange(String start, String end);

  /// Filter sheet section.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get eventsFilterCategory;

  /// Filter sheet section.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get eventsFilterDate;

  /// Filter sheet section.
  ///
  /// In en, this message translates to:
  /// **'Show only'**
  String get eventsFilterShowOnly;

  /// Filter sheet checkbox.
  ///
  /// In en, this message translates to:
  /// **'I’m going'**
  String get eventsFilterGoing;

  /// Filter sheet checkbox.
  ///
  /// In en, this message translates to:
  /// **'Donations open'**
  String get eventsFilterDonationsOpen;

  /// Filter sheet checkbox hint.
  ///
  /// In en, this message translates to:
  /// **'Events accepting contributions'**
  String get eventsFilterDonationsOpenHint;

  /// Filter sheet checkbox.
  ///
  /// In en, this message translates to:
  /// **'Has spots left'**
  String get eventsFilterHasSpots;

  /// Filter sheet: clears the filters.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get eventsFilterReset;

  /// Filter sheet: applies the filters; live count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No events} =1{Show 1 event} other{Show {count} events}}'**
  String eventsFilterShow(int count);

  /// Calendar view tooltip.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get eventsCalendarPreviousMonth;

  /// Calendar view tooltip.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get eventsCalendarNextMonth;

  /// Calendar view: events on the selected day.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No events} =1{1 event} other{{count} events}}'**
  String eventsDayCount(int count);

  /// Calendar view: selected day has no events.
  ///
  /// In en, this message translates to:
  /// **'No events on this day.'**
  String get eventsCalendarEmptyDay;

  /// Event card: the user joined.
  ///
  /// In en, this message translates to:
  /// **'Going'**
  String get eventCardGoing;

  /// Event card: the user is on the waitlist.
  ///
  /// In en, this message translates to:
  /// **'Waitlisted'**
  String get eventCardWaitlisted;

  /// Event card and detail: the event was cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get eventCardCancelled;

  /// Event card: people going.
  ///
  /// In en, this message translates to:
  /// **'{count} going'**
  String eventGoingCount(int count);

  /// Event start and end time.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String eventTimeRange(String start, String end);

  /// Comment age in minutes.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String eventTimeAgoMinutes(int count);

  /// Comment age in hours.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String eventTimeAgoHours(int count);

  /// Comment age in days.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String eventTimeAgoDays(int count);

  /// Badge for a member type (comments, participants).
  ///
  /// In en, this message translates to:
  /// **'{type, select, student{Student} staff{Staff} alumni{Old boy} guardian{Parent} admin{Staff} other{Member}}'**
  String eventMemberType(String type);

  /// Participants: the user’s own row.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get eventYou;

  /// RSVP error event_full.
  ///
  /// In en, this message translates to:
  /// **'This event just filled up.'**
  String get eventErrorFull;

  /// Error event_cancelled.
  ///
  /// In en, this message translates to:
  /// **'This event was cancelled.'**
  String get eventErrorCancelled;

  /// RSVP error event_ended.
  ///
  /// In en, this message translates to:
  /// **'This event has already ended.'**
  String get eventErrorEnded;

  /// RSVP error rsvp_closed.
  ///
  /// In en, this message translates to:
  /// **'This event doesn’t take RSVPs.'**
  String get eventErrorRsvpClosed;

  /// Join failed toast (3.6).
  ///
  /// In en, this message translates to:
  /// **'Couldn’t join this event. Please try again.'**
  String get eventJoinFailed;

  /// Event details: 404.
  ///
  /// In en, this message translates to:
  /// **'This event isn’t available'**
  String get eventDetailNotAvailableTitle;

  /// Event details: 404 message.
  ///
  /// In en, this message translates to:
  /// **'It may have been removed, or it isn’t open to you.'**
  String get eventDetailNotAvailableMessage;

  /// Event details: cancelled banner.
  ///
  /// In en, this message translates to:
  /// **'This event was cancelled'**
  String get eventDetailCancelledTitle;

  /// Event details: sessions.
  ///
  /// In en, this message translates to:
  /// **'Agenda'**
  String get eventDetailAgenda;

  /// RSVP card pill when going.
  ///
  /// In en, this message translates to:
  /// **'● Confirmed'**
  String get eventDetailConfirmed;

  /// RSVP card pill when on the waitlist.
  ///
  /// In en, this message translates to:
  /// **'● Waitlisted'**
  String get eventDetailWaitlisted;

  /// RSVP card pill for a cancelled event.
  ///
  /// In en, this message translates to:
  /// **'● Cancelled'**
  String get eventDetailCancelledPill;

  /// RSVP card pill when the event has a capacity.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{● Full} =1{● 1 spot left} other{● {count} spots left}}'**
  String eventDetailSpotsLeft(int count);

  /// RSVP card and cancel sheet.
  ///
  /// In en, this message translates to:
  /// **'Cancel RSVP'**
  String get eventDetailCancelRsvp;

  /// RSVP card when waitlisted.
  ///
  /// In en, this message translates to:
  /// **'Leave waitlist'**
  String get eventDetailLeaveWaitlist;

  /// RSVP card and toast when waitlisted.
  ///
  /// In en, this message translates to:
  /// **'You’re on the waitlist. We’ll email you if a spot opens.'**
  String get eventDetailOnWaitlist;

  /// RSVP card.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person going} other{{count} people going}}'**
  String eventDetailPeopleGoing(int count);

  /// Funding card supporters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 supporter} other{{count} supporters}}'**
  String eventSupporters(int count);

  /// Join confirm sheet (3.1).
  ///
  /// In en, this message translates to:
  /// **'Do you want to join this event?'**
  String get eventJoinConfirmTitle;

  /// Join success toast (3.2).
  ///
  /// In en, this message translates to:
  /// **'You’ve successfully joined this event!'**
  String get eventJoinedToast;

  /// After joining (3.3).
  ///
  /// In en, this message translates to:
  /// **'You’re going!'**
  String get eventJoinedSheetTitle;

  /// After joining (3.3).
  ///
  /// In en, this message translates to:
  /// **'Add “{title}” to your calendar and we’ll remind you so you don’t miss it.'**
  String eventJoinedSheetMessage(String title);

  /// After joining (3.3).
  ///
  /// In en, this message translates to:
  /// **'Add to calendar & remind me'**
  String get eventJoinedSheetAdd;

  /// After joining (3.3).
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get eventJoinedSheetNotNow;

  /// Cancel RSVP sheet (3.4).
  ///
  /// In en, this message translates to:
  /// **'Cancel your RSVP?'**
  String get eventCancelRsvpTitle;

  /// Cancel RSVP sheet (3.4).
  ///
  /// In en, this message translates to:
  /// **'Your spot will be released and the organizers will be notified. You can rejoin later if spots are still available.'**
  String get eventCancelRsvpMessage;

  /// Cancel RSVP / decline sheets: keeps the RSVP.
  ///
  /// In en, this message translates to:
  /// **'Keep my spot'**
  String get eventKeepMySpot;

  /// Cancel RSVP result toast (3.5).
  ///
  /// In en, this message translates to:
  /// **'Your RSVP was cancelled.'**
  String get eventRsvpCancelledToast;

  /// Reaction button tooltip.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, like{Like} heart{Love} celebrate{Celebrate} clap{Clap} other{React}}'**
  String eventReaction(String kind);

  /// Comment composer send button.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get eventCommentSend;

  /// Comment action.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get eventCommentReply;

  /// Comment like button tooltip.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get eventCommentLike;

  /// Comment action (own comments) and its confirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get eventCommentDelete;

  /// Delete comment sheet.
  ///
  /// In en, this message translates to:
  /// **'Delete this comment?'**
  String get eventCommentDeleteTitle;

  /// Event details: opens the comments list.
  ///
  /// In en, this message translates to:
  /// **'View all {count} comments'**
  String eventCommentsViewAll(int count);

  /// Comments empty state (2.7).
  ///
  /// In en, this message translates to:
  /// **'No comments yet'**
  String get eventCommentsEmptyTitle;

  /// Comments empty state (2.7).
  ///
  /// In en, this message translates to:
  /// **'Be the first to share a thought about this event.'**
  String get eventCommentsEmptyMessage;

  /// Comments sort.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get eventCommentsNewest;

  /// Comments sort: most liked.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get eventCommentsTop;

  /// Comment composer while replying.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String eventCommentReplyingTo(String name);

  /// Comment: shows its replies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{View 1 reply} other{View {count} replies}}'**
  String eventCommentReplies(int count);

  /// Comment: hides its replies.
  ///
  /// In en, this message translates to:
  /// **'Hide replies'**
  String get eventCommentHideReplies;

  /// Participants screen title.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get eventParticipantsTitle;

  /// Participants search.
  ///
  /// In en, this message translates to:
  /// **'Search participants'**
  String get eventParticipantsSearchHint;

  /// Participants: the selected chip with its count, e.g. "All 86".
  ///
  /// In en, this message translates to:
  /// **'{label} {count}'**
  String eventParticipantsChip(String label, int count);

  /// Participants filter chip.
  ///
  /// In en, this message translates to:
  /// **'{type, select, student{Students} staff{Staff} alumni{Old boys} guardian{Parents} other{All}}'**
  String eventParticipantsType(String type);

  /// Participants list header.
  ///
  /// In en, this message translates to:
  /// **'Going'**
  String get eventParticipantsGoing;

  /// Participants: the user’s own row action.
  ///
  /// In en, this message translates to:
  /// **'Decline Attendance'**
  String get eventParticipantsDecline;

  /// Participants: floating join button.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get eventParticipantsJoin;

  /// Participants empty state (4.4).
  ///
  /// In en, this message translates to:
  /// **'No one has joined yet'**
  String get eventParticipantsEmptyTitle;

  /// Participants empty state (4.4).
  ///
  /// In en, this message translates to:
  /// **'Be the first to join this event and invite others along.'**
  String get eventParticipantsEmptyMessage;

  /// Participants empty state action.
  ///
  /// In en, this message translates to:
  /// **'Join event'**
  String get eventParticipantsJoinEvent;

  /// Participants: search found nobody.
  ///
  /// In en, this message translates to:
  /// **'No participants found'**
  String get eventParticipantsNoResults;

  /// Decline sheet (4.6).
  ///
  /// In en, this message translates to:
  /// **'Decline attendance?'**
  String get eventDeclineTitle;

  /// Decline sheet (4.6).
  ///
  /// In en, this message translates to:
  /// **'Your spot will be released and you’ll be removed from the participants list. You can rejoin later if spots are still available.'**
  String get eventDeclineMessage;

  /// Decline sheet destructive action.
  ///
  /// In en, this message translates to:
  /// **'Decline attendance'**
  String get eventDeclineConfirm;

  /// Donate form funding header.
  ///
  /// In en, this message translates to:
  /// **'Help fund this event'**
  String get donationHelpFund;

  /// Donate form: funded percent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String donationPercent(int percent);

  /// Donate: custom amount chip.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get donationCustom;

  /// Donate: custom amount field.
  ///
  /// In en, this message translates to:
  /// **'Custom amount ({currency})'**
  String donationCustomLabel(String currency);

  /// Donate: amount too small.
  ///
  /// In en, this message translates to:
  /// **'Minimum donation is {amount}'**
  String donationMinimum(String amount);

  /// Donate: amount too large.
  ///
  /// In en, this message translates to:
  /// **'Maximum donation is {amount}'**
  String donationMaximum(String amount);

  /// Donate: message field.
  ///
  /// In en, this message translates to:
  /// **'Leave a message of support (optional)'**
  String get donationMessageLabel;

  /// Donate: message hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Fervet Opus in Campis! Go Robotics!'**
  String get donationMessageHint;

  /// Donate: anonymous switch.
  ///
  /// In en, this message translates to:
  /// **'Donate anonymously'**
  String get donationAnonymous;

  /// Donate: anonymous switch hint.
  ///
  /// In en, this message translates to:
  /// **'Hide your name from the public roll'**
  String get donationAnonymousHint;

  /// Donate button.
  ///
  /// In en, this message translates to:
  /// **'Donate {amount}'**
  String donationSubmit(String amount);

  /// Donate button while paying (5.5).
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get donationProcessing;

  /// Donate: under the button.
  ///
  /// In en, this message translates to:
  /// **'256-bit SSL encrypted · Secure payment via JC Trust'**
  String get donationSecure;

  /// Merchant name on the card payment sheet.
  ///
  /// In en, this message translates to:
  /// **'Jamaica College'**
  String get donationMerchant;

  /// Donation success (5.6).
  ///
  /// In en, this message translates to:
  /// **'Thank You for Your Donation!'**
  String get donationThanksTitle;

  /// Donation receipt row.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get donationReceiptAmount;

  /// Donation receipt row.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get donationReceiptEvent;

  /// Donation receipt row.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get donationReceiptPayment;

  /// Donation receipt row.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get donationReceiptDate;

  /// Donation receipt row.
  ///
  /// In en, this message translates to:
  /// **'Receipt no.'**
  String get donationReceiptNumber;

  /// Donation receipt: the card.
  ///
  /// In en, this message translates to:
  /// **'{brand} •••• {last4}'**
  String donationCard(String brand, String last4);

  /// Donation success.
  ///
  /// In en, this message translates to:
  /// **'Back to event'**
  String get donationBackToEvent;

  /// Donation success.
  ///
  /// In en, this message translates to:
  /// **'Email me a receipt'**
  String get donationEmailReceipt;

  /// Toast after emailing the receipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt sent to your email.'**
  String get donationReceiptSent;

  /// Receipt not_completed.
  ///
  /// In en, this message translates to:
  /// **'Your receipt will be ready once the payment is confirmed.'**
  String get donationReceiptNotReady;

  /// Donation failed (5.7).
  ///
  /// In en, this message translates to:
  /// **'Payment didn’t go through'**
  String get donationFailedTitle;

  /// Donation failed (5.7).
  ///
  /// In en, this message translates to:
  /// **'Your card was declined. You haven’t been charged. Please try again or use a different payment method.'**
  String get donationFailedMessage;

  /// Donation failed (5.7).
  ///
  /// In en, this message translates to:
  /// **'Use another payment method'**
  String get donationOtherMethod;

  /// Donation failed (5.7).
  ///
  /// In en, this message translates to:
  /// **'Cancel donation'**
  String get donationCancel;

  /// Donation still pending after 30 s.
  ///
  /// In en, this message translates to:
  /// **'We’re confirming your payment'**
  String get donationConfirmingTitle;

  /// Donation still pending after 30 s.
  ///
  /// In en, this message translates to:
  /// **'This can take a minute. We’ll email your receipt as soon as it’s confirmed.'**
  String get donationConfirmingMessage;

  /// Error donations_closed.
  ///
  /// In en, this message translates to:
  /// **'This event isn’t taking donations any more.'**
  String get donationErrorClosed;

  /// Donate form: the event date and venue under its title.
  ///
  /// In en, this message translates to:
  /// **'{date} · {venue}'**
  String donationEventLine(String date, String venue);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
