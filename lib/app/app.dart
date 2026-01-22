import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forinterview/app/routes.dart';
import 'package:forinterview/core/storage/hive_service.dart';
import 'package:forinterview/core/theme/app_theme.dart';
import 'package:forinterview/features/auth/data/auth_repository_impl.dart';
import 'package:forinterview/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:forinterview/features/auth/presentation/screens/login_screen.dart';
import 'package:forinterview/features/auth/presentation/screens/register_screen.dart';
import 'package:forinterview/features/auth/presentation/screens/splash_screen.dart';
import 'package:forinterview/features/settings/data/settings_repository_impl.dart';
import 'package:forinterview/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:forinterview/features/settings/presentation/screens/settings_screen.dart';
import 'package:forinterview/features/todos/data/todo_repository_impl.dart';
import 'package:forinterview/features/todos/presentation/bloc/todo_bloc.dart';
import 'package:forinterview/features/home/presentation/screens/home_screen.dart';
import 'package:forinterview/features/profile/presentation/screens/profile_screen.dart';

class AppBootstrap extends StatelessWidget {
  final HiveService hiveService;

  const AppBootstrap({super.key, required this.hiveService});

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepositoryImpl(hiveService);
    final settingsRepository = SettingsRepositoryImpl(hiveService);
    final todoRepository = TodoRepositoryImpl(hiveService);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: settingsRepository),
        RepositoryProvider.value(value: todoRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(
              authRepository: context.read<AuthRepositoryImpl>(),
            )..add(const AuthEvent.sessionCheckRequested()),
          ),
          BlocProvider(
            create: (context) => SettingsBloc(
              settingsRepository: context.read<SettingsRepositoryImpl>(),
            )..add(const SettingsEvent.loadRequested()),
          ),
          BlocProvider(
            create: (context) => TodoBloc(
              todoRepository: context.read<TodoRepositoryImpl>(),
            )..add(const TodoEvent.loadRequested()),
          ),
        ],
        child: BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, state) {
            final themeData = AppTheme.buildTheme(
              primaryColor: state.primaryColor,
              isDarkMode: state.isDarkMode,
            );
            return MaterialApp(
              title: 'Bloc To-Do Suite',
              debugShowCheckedModeBanner: false,
              theme: themeData.lightTheme,
              darkTheme: themeData.darkTheme,
              themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
              home: const SplashScreen(),
              routes: {
                AppRoutes.login: (_) => const LoginScreen(),
                AppRoutes.register: (_) => const RegisterScreen(),
                AppRoutes.home: (_) => const HomeScreen(),
                AppRoutes.profile: (_) => const ProfileScreen(),
                AppRoutes.settings: (_) => const SettingsScreen(),
              },
            );
          },
        ),
      ),
    );
  }
}
