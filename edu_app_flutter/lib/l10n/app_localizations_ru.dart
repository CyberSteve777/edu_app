// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'ЭОС РУ ВУЗ';

  @override
  String get loginSubtitle => 'Вход и регистрация по электронной почте';

  @override
  String get signOut => 'Выйти';

  @override
  String get dashboard => 'Главная';

  @override
  String get courses => 'Дисциплины';

  @override
  String get settings => 'Настройки';

  @override
  String welcomeUser(String name) {
    return 'Добро пожаловать, $name!';
  }

  @override
  String programGroup(String program, String group) {
    return '$program • $group';
  }

  @override
  String get avgGrade => 'Средний балл';

  @override
  String get courseYear => 'Курс';

  @override
  String get courseCount => 'Дисциплин';

  @override
  String get coursesTitle => 'Учебные дисциплины';

  @override
  String get materials => 'Учебные материалы';

  @override
  String get quizzes => 'Тесты и контрольные';

  @override
  String get teacherEditHint =>
      'Режим преподавателя: можно добавлять и редактировать материалы.';

  @override
  String get addMaterial => 'Добавить материал';

  @override
  String get addQuiz => 'Добавить тест';

  @override
  String get edit => 'Изменить';

  @override
  String get delete => 'Удалить';

  @override
  String get save => 'Сохранить';

  @override
  String get cancel => 'Отмена';

  @override
  String get titleLabel => 'Заголовок';

  @override
  String get bodyLabel => 'Содержание';

  @override
  String get descriptionLabel => 'Описание';

  @override
  String get theme => 'Тема оформления';

  @override
  String get themeSystem => 'Как в системе';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get language => 'Язык';

  @override
  String get langRussian => 'Русский';

  @override
  String get langEnglish => 'English';

  @override
  String get role => 'Роль в системе';

  @override
  String get roleStudent => 'Студент';

  @override
  String get roleTeacher => 'Преподаватель';

  @override
  String get roleAdmin => 'Администратор';

  @override
  String get profilePhotoUrl => 'URL фотографии профиля';

  @override
  String get saveProfilePhoto => 'Сохранить фото';

  @override
  String get profilePhotoUpdated => 'Фото профиля обновлено';

  @override
  String get roleUpdated => 'Роль обновлена';

  @override
  String loadError(String message) {
    return 'Ошибка загрузки: $message';
  }

  @override
  String get teacherOnly => 'Доступно только преподавателям';

  @override
  String get backToCourses => 'К списку дисциплин';

  @override
  String get loginExistingUser => 'Уже есть аккаунт';

  @override
  String get loginWithInvite => 'Новый пользователь по коду';

  @override
  String get inviteCodeLabel => 'Код приглашения';

  @override
  String get inviteValidate => 'Проверить код';

  @override
  String get inviteInvalid => 'Код недействителен или устарел';

  @override
  String inviteValidEmailHint(String email) {
    return 'Зарегистрируйтесь с адреса: $email';
  }

  @override
  String get aboutUser => 'О пользователе';

  @override
  String get aboutCoursesStudying => 'Дисциплины (обучение)';

  @override
  String get aboutCoursesTeaching => 'Дисциплины (ведение)';

  @override
  String get aboutStatus => 'Статус';

  @override
  String get aboutEmail => 'Электронная почта';

  @override
  String get menuLanguage => 'Язык интерфейса';

  @override
  String get menuTheme => 'Тема оформления';

  @override
  String get pickProfilePhoto => 'Фото профиля…';

  @override
  String get registrationFlowHint =>
      'Сначала проверьте код приглашения, затем зарегистрируйтесь или войдите с указанным email.';

  @override
  String get authEmail => 'Электронная почта';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authSignIn => 'Войти';

  @override
  String get authForgotPassword => 'Забыли пароль?';

  @override
  String get authNoAccount => 'Нет аккаунта?';

  @override
  String get authSignUp => 'Регистрация';

  @override
  String get authHasAccount => 'Уже есть аккаунт?';

  @override
  String get authSignInShort => 'Войти';

  @override
  String get authContinue => 'Продолжить';

  @override
  String get authRegisterTitle => 'Регистрация';

  @override
  String get authVerifyRegistrationTitle => 'Код из письма';

  @override
  String get authVerifyResetTitle => 'Код для сброса пароля';

  @override
  String get authVerificationHint =>
      'Мы отправили код на вашу почту. Введите его ниже.';

  @override
  String get authVerify => 'Подтвердить';

  @override
  String get authResendCode => 'Отправить код повторно';

  @override
  String get authResetTitle => 'Сброс пароля';

  @override
  String get authResetHint =>
      'Укажите адрес почты — отправим код для сброса пароля.';

  @override
  String get authRequestReset => 'Отправить код';

  @override
  String get authSetPasswordTitle => 'Задайте пароль';

  @override
  String get authNewPasswordTitle => 'Новый пароль';

  @override
  String get authCompleteRegister => 'Завершить регистрацию';

  @override
  String get authSaveNewPassword => 'Сохранить новый пароль';

  @override
  String get authBackToSignIn => 'Ко входу';

  @override
  String get authBackToRegister => 'К регистрации';
}
