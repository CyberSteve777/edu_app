import 'package:edu_app_client/edu_app_client.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Server-side app profile (role, FIO, theme, avatar).
class AppProfileCubit extends Cubit<AppUserProfile?> {
  AppProfileCubit(this._client) : super(null);

  final Client _client;

  /// Teachers and admins may edit LMS course content.
  bool get canEditCourses {
    final r = state?.role;
    return r == 'teacher' || r == 'admin';
  }

  Future<void> refresh() async {
    emit(await _client.lms.getMyAppUserProfile());
  }

  Future<void> setThemePreference(String themePreference) async {
    emit(await _client.lms.updateMyTheme(themePreference));
  }

  Future<void> setAvatarBase64(String? avatarBase64) async {
    emit(await _client.lms.updateMyAvatarBase64(avatarBase64));
  }
}
