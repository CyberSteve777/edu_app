import 'package:edu_app_client/edu_app_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'app/app.dart';
import 'app/router.dart';
import 'core/di/service_locator.dart';
import 'core/settings/app_settings_cubit.dart';
import 'features/auth/presentation/app_profile_cubit.dart';

late final Client client;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final serverUrl = await getServerUrl();

  client = Client(serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  client.auth.initialize();

  setupLocator();

  final router = createAppRouter();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AppSettingsCubit()..load()),
        BlocProvider(create: (_) => AppProfileCubit(client)),
      ],
      child: EduApp(router: router),
    ),
  );
}
