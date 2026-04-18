// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'LMS';

  @override
  String get loginSubtitle => 'Sign in or register with email';

  @override
  String get signOut => 'Sign out';

  @override
  String get dashboard => 'Home';

  @override
  String get courses => 'Courses';

  @override
  String get settings => 'Settings';

  @override
  String welcomeUser(String name) {
    return 'Welcome, $name!';
  }

  @override
  String programGroup(String program, String group) {
    return '$program • $group';
  }

  @override
  String get avgGrade => 'Average grade';

  @override
  String get courseYear => 'Year';

  @override
  String get courseCount => 'Courses';

  @override
  String get coursesTitle => 'Courses';

  @override
  String get materials => 'Learning materials';

  @override
  String get quizzes => 'Tests and assessments';

  @override
  String get teacherEditHint => 'Teacher mode: you can add and edit content.';

  @override
  String get addMaterial => 'Add material';

  @override
  String get addQuiz => 'Add quiz';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get titleLabel => 'Title';

  @override
  String get bodyLabel => 'Content';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get langRussian => 'Russian';

  @override
  String get langEnglish => 'English';

  @override
  String get role => 'Role';

  @override
  String get roleStudent => 'Student';

  @override
  String get roleTeacher => 'Teacher';

  @override
  String get roleAdmin => 'Administrator';

  @override
  String get profilePhotoUrl => 'Profile photo URL';

  @override
  String get saveProfilePhoto => 'Save photo';

  @override
  String get profilePhotoUpdated => 'Profile photo updated';

  @override
  String get roleUpdated => 'Role updated';

  @override
  String loadError(String message) {
    return 'Load error: $message';
  }

  @override
  String get teacherOnly => 'Teachers only';

  @override
  String get backToCourses => 'Back to courses';

  @override
  String get loginExistingUser => 'I already have an account';

  @override
  String get loginWithInvite => 'New user with invite code';

  @override
  String get inviteCodeLabel => 'Invite code';

  @override
  String get inviteValidate => 'Verify code';

  @override
  String get inviteInvalid => 'Invalid or expired invite code';

  @override
  String inviteValidEmailHint(String email) {
    return 'Register using email: $email';
  }

  @override
  String get aboutUser => 'About user';

  @override
  String get aboutCoursesStudying => 'Courses (studying)';

  @override
  String get aboutCoursesTeaching => 'Courses (teaching)';

  @override
  String get aboutStatus => 'Status';

  @override
  String get aboutEmail => 'Email';

  @override
  String get menuLanguage => 'Interface language';

  @override
  String get menuTheme => 'Theme';

  @override
  String get pickProfilePhoto => 'Profile photo…';

  @override
  String get registrationFlowHint =>
      'Verify your invite code first, then register or sign in with the same email.';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authNoAccount => 'No account?';

  @override
  String get authSignUp => 'Sign up';

  @override
  String get authHasAccount => 'Already have an account?';

  @override
  String get authSignInShort => 'Sign in';

  @override
  String get authContinue => 'Continue';

  @override
  String get authRegisterTitle => 'Sign up';

  @override
  String get authVerifyRegistrationTitle => 'Verification code';

  @override
  String get authVerifyResetTitle => 'Reset verification code';

  @override
  String get authVerificationHint =>
      'We sent a code to your email. Enter it below.';

  @override
  String get authVerify => 'Verify';

  @override
  String get authResendCode => 'Resend code';

  @override
  String get authResetTitle => 'Reset password';

  @override
  String get authResetHint =>
      'Enter your email address and we will send a reset code.';

  @override
  String get authRequestReset => 'Send reset code';

  @override
  String get authSetPasswordTitle => 'Choose a password';

  @override
  String get authNewPasswordTitle => 'New password';

  @override
  String get authCompleteRegister => 'Complete registration';

  @override
  String get authSaveNewPassword => 'Save new password';

  @override
  String get authBackToSignIn => 'Back to sign in';

  @override
  String get authBackToRegister => 'Back to sign up';
}
