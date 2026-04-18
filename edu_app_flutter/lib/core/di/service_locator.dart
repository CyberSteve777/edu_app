import 'package:get_it/get_it.dart';

import '../../features/lms/data/university_repository.dart';
import '../../main.dart';

final GetIt locator = GetIt.instance;

void setupLocator() {
  if (!locator.isRegistered<UniversityRepository>()) {
    locator.registerLazySingleton<UniversityRepository>(
      () => UniversityRepository(client),
    );
  }
}
