import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'ЭОС РУ ВУЗ'**
  String get appTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Вход и регистрация по электронной почте'**
  String get loginSubtitle;

  /// No description provided for @signOut.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get signOut;

  /// No description provided for @dashboard.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get dashboard;

  /// No description provided for @courses.
  ///
  /// In ru, this message translates to:
  /// **'Дисциплины'**
  String get courses;

  /// No description provided for @settings.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settings;

  /// No description provided for @welcomeUser.
  ///
  /// In ru, this message translates to:
  /// **'Добро пожаловать, {name}!'**
  String welcomeUser(String name);

  /// No description provided for @programGroup.
  ///
  /// In ru, this message translates to:
  /// **'{program} • {group}'**
  String programGroup(String program, String group);

  /// No description provided for @avgGrade.
  ///
  /// In ru, this message translates to:
  /// **'Средний балл'**
  String get avgGrade;

  /// No description provided for @courseYear.
  ///
  /// In ru, this message translates to:
  /// **'Курс'**
  String get courseYear;

  /// No description provided for @courseCount.
  ///
  /// In ru, this message translates to:
  /// **'Дисциплин'**
  String get courseCount;

  /// No description provided for @coursesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Учебные дисциплины'**
  String get coursesTitle;

  /// No description provided for @materials.
  ///
  /// In ru, this message translates to:
  /// **'Учебные материалы'**
  String get materials;

  /// No description provided for @quizzes.
  ///
  /// In ru, this message translates to:
  /// **'Тесты и контрольные'**
  String get quizzes;

  /// No description provided for @teacherEditHint.
  ///
  /// In ru, this message translates to:
  /// **'Режим преподавателя: можно добавлять и редактировать материалы.'**
  String get teacherEditHint;

  /// No description provided for @addMaterial.
  ///
  /// In ru, this message translates to:
  /// **'Добавить материал'**
  String get addMaterial;

  /// No description provided for @addQuiz.
  ///
  /// In ru, this message translates to:
  /// **'Добавить тест'**
  String get addQuiz;

  /// No description provided for @edit.
  ///
  /// In ru, this message translates to:
  /// **'Изменить'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @titleLabel.
  ///
  /// In ru, this message translates to:
  /// **'Заголовок'**
  String get titleLabel;

  /// No description provided for @bodyLabel.
  ///
  /// In ru, this message translates to:
  /// **'Содержание'**
  String get bodyLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In ru, this message translates to:
  /// **'Описание'**
  String get descriptionLabel;

  /// No description provided for @theme.
  ///
  /// In ru, this message translates to:
  /// **'Тема оформления'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In ru, this message translates to:
  /// **'Как в системе'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get language;

  /// No description provided for @langRussian.
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get langRussian;

  /// No description provided for @langEnglish.
  ///
  /// In ru, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @role.
  ///
  /// In ru, this message translates to:
  /// **'Роль в системе'**
  String get role;

  /// No description provided for @roleStudent.
  ///
  /// In ru, this message translates to:
  /// **'Студент'**
  String get roleStudent;

  /// No description provided for @roleTeacher.
  ///
  /// In ru, this message translates to:
  /// **'Преподаватель'**
  String get roleTeacher;

  /// No description provided for @roleAdmin.
  ///
  /// In ru, this message translates to:
  /// **'Администратор'**
  String get roleAdmin;

  /// No description provided for @profilePhotoUrl.
  ///
  /// In ru, this message translates to:
  /// **'URL фотографии профиля'**
  String get profilePhotoUrl;

  /// No description provided for @saveProfilePhoto.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить фото'**
  String get saveProfilePhoto;

  /// No description provided for @profilePhotoUpdated.
  ///
  /// In ru, this message translates to:
  /// **'Фото профиля обновлено'**
  String get profilePhotoUpdated;

  /// No description provided for @roleUpdated.
  ///
  /// In ru, this message translates to:
  /// **'Роль обновлена'**
  String get roleUpdated;

  /// No description provided for @loadError.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка загрузки: {message}'**
  String loadError(String message);

  /// No description provided for @teacherOnly.
  ///
  /// In ru, this message translates to:
  /// **'Доступно только преподавателям'**
  String get teacherOnly;

  /// No description provided for @backToCourses.
  ///
  /// In ru, this message translates to:
  /// **'К списку дисциплин'**
  String get backToCourses;

  /// No description provided for @loginExistingUser.
  ///
  /// In ru, this message translates to:
  /// **'Уже есть аккаунт'**
  String get loginExistingUser;

  /// No description provided for @loginWithInvite.
  ///
  /// In ru, this message translates to:
  /// **'Новый пользователь по коду'**
  String get loginWithInvite;

  /// No description provided for @inviteCodeLabel.
  ///
  /// In ru, this message translates to:
  /// **'Код приглашения'**
  String get inviteCodeLabel;

  /// No description provided for @inviteValidate.
  ///
  /// In ru, this message translates to:
  /// **'Проверить код'**
  String get inviteValidate;

  /// No description provided for @inviteInvalid.
  ///
  /// In ru, this message translates to:
  /// **'Код недействителен или устарел'**
  String get inviteInvalid;

  /// No description provided for @inviteValidEmailHint.
  ///
  /// In ru, this message translates to:
  /// **'Зарегистрируйтесь с адреса: {email}'**
  String inviteValidEmailHint(String email);

  /// No description provided for @aboutUser.
  ///
  /// In ru, this message translates to:
  /// **'О пользователе'**
  String get aboutUser;

  /// No description provided for @aboutCoursesStudying.
  ///
  /// In ru, this message translates to:
  /// **'Дисциплины (обучение)'**
  String get aboutCoursesStudying;

  /// No description provided for @aboutCoursesTeaching.
  ///
  /// In ru, this message translates to:
  /// **'Дисциплины (ведение)'**
  String get aboutCoursesTeaching;

  /// No description provided for @aboutStatus.
  ///
  /// In ru, this message translates to:
  /// **'Статус'**
  String get aboutStatus;

  /// No description provided for @aboutEmail.
  ///
  /// In ru, this message translates to:
  /// **'Электронная почта'**
  String get aboutEmail;

  /// No description provided for @menuLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Язык интерфейса'**
  String get menuLanguage;

  /// No description provided for @menuTheme.
  ///
  /// In ru, this message translates to:
  /// **'Тема оформления'**
  String get menuTheme;

  /// No description provided for @pickProfilePhoto.
  ///
  /// In ru, this message translates to:
  /// **'Фото профиля…'**
  String get pickProfilePhoto;

  /// No description provided for @registrationFlowHint.
  ///
  /// In ru, this message translates to:
  /// **'Сначала проверьте код приглашения, затем зарегистрируйтесь или войдите с указанным email.'**
  String get registrationFlowHint;

  /// No description provided for @authEmail.
  ///
  /// In ru, this message translates to:
  /// **'Электронная почта'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get authPassword;

  /// No description provided for @authSignIn.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get authSignIn;

  /// No description provided for @authForgotPassword.
  ///
  /// In ru, this message translates to:
  /// **'Забыли пароль?'**
  String get authForgotPassword;

  /// No description provided for @authNoAccount.
  ///
  /// In ru, this message translates to:
  /// **'Нет аккаунта?'**
  String get authNoAccount;

  /// No description provided for @authSignUp.
  ///
  /// In ru, this message translates to:
  /// **'Регистрация'**
  String get authSignUp;

  /// No description provided for @authHasAccount.
  ///
  /// In ru, this message translates to:
  /// **'Уже есть аккаунт?'**
  String get authHasAccount;

  /// No description provided for @authSignInShort.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get authSignInShort;

  /// No description provided for @authContinue.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get authContinue;

  /// No description provided for @authRegisterTitle.
  ///
  /// In ru, this message translates to:
  /// **'Регистрация'**
  String get authRegisterTitle;

  /// No description provided for @authVerifyRegistrationTitle.
  ///
  /// In ru, this message translates to:
  /// **'Код из письма'**
  String get authVerifyRegistrationTitle;

  /// No description provided for @authVerifyResetTitle.
  ///
  /// In ru, this message translates to:
  /// **'Код для сброса пароля'**
  String get authVerifyResetTitle;

  /// No description provided for @authVerificationHint.
  ///
  /// In ru, this message translates to:
  /// **'Мы отправили код на вашу почту. Введите его ниже.'**
  String get authVerificationHint;

  /// No description provided for @authVerify.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердить'**
  String get authVerify;

  /// No description provided for @authResendCode.
  ///
  /// In ru, this message translates to:
  /// **'Отправить код повторно'**
  String get authResendCode;

  /// No description provided for @authResetTitle.
  ///
  /// In ru, this message translates to:
  /// **'Сброс пароля'**
  String get authResetTitle;

  /// No description provided for @authResetHint.
  ///
  /// In ru, this message translates to:
  /// **'Укажите адрес почты — отправим код для сброса пароля.'**
  String get authResetHint;

  /// No description provided for @authRequestReset.
  ///
  /// In ru, this message translates to:
  /// **'Отправить код'**
  String get authRequestReset;

  /// No description provided for @authSetPasswordTitle.
  ///
  /// In ru, this message translates to:
  /// **'Задайте пароль'**
  String get authSetPasswordTitle;

  /// No description provided for @authNewPasswordTitle.
  ///
  /// In ru, this message translates to:
  /// **'Новый пароль'**
  String get authNewPasswordTitle;

  /// No description provided for @authCompleteRegister.
  ///
  /// In ru, this message translates to:
  /// **'Завершить регистрацию'**
  String get authCompleteRegister;

  /// No description provided for @authSaveNewPassword.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить новый пароль'**
  String get authSaveNewPassword;

  /// No description provided for @authBackToSignIn.
  ///
  /// In ru, this message translates to:
  /// **'Ко входу'**
  String get authBackToSignIn;

  /// No description provided for @authBackToRegister.
  ///
  /// In ru, this message translates to:
  /// **'К регистрации'**
  String get authBackToRegister;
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
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
