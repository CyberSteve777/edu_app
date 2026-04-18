import 'package:edu_app_client/edu_app_client.dart';

class UniversityRepository {
  UniversityRepository(this._client);

  final Client _client;

  Future<InvitePreview> validateInviteCode(String code) =>
      _client.invite.validateInviteCode(code);

  Future<AppUserProfile> claimInvite(String inviteCode) => _client.lms.claimInvite(inviteCode);

  Future<AppUserProfile> getMyAppUserProfile() => _client.lms.getMyAppUserProfile();

  Future<AppUserProfile> updateMyTheme(String themePreference) =>
      _client.lms.updateMyTheme(themePreference);

  Future<AppUserProfile> updateMyAvatarBase64(String? avatarBase64) =>
      _client.lms.updateMyAvatarBase64(avatarBase64);

  Future<UserAboutInfo> getUserAbout() => _client.lms.getUserAbout();

  Future<StudentProfile?> getStudentProfile() => _client.lms.getStudentProfile();

  Future<List<CourseInfo>> getCourses() => _client.lms.getCourses();

  Future<CourseInfo?> getCourseById(int id) => _client.lms.getCourseById(id);

  Future<List<LearningMaterial>> getLearningMaterials(int courseId) =>
      _client.lms.getLearningMaterials(courseId);

  Future<List<CourseQuiz>> getCourseQuizzes(int courseId) => _client.lms.getCourseQuizzes(courseId);

  Future<LearningMaterial> saveLearningMaterial(LearningMaterial row) =>
      _client.lms.saveLearningMaterial(row);

  Future<void> deleteLearningMaterial(int id) => _client.lms.deleteLearningMaterial(id);

  Future<CourseQuiz> saveCourseQuiz(CourseQuiz row) => _client.lms.saveCourseQuiz(row);

  Future<void> deleteCourseQuiz(int id) => _client.lms.deleteCourseQuiz(id);
}
