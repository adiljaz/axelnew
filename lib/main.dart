import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forinterview/app/app.dart';
import 'package:forinterview/core/error/app_bloc_observer.dart';
import 'package:forinterview/core/storage/hive_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  final hiveService = HiveService();
  await hiveService.initialize();
  runApp(AppBootstrap(hiveService: hiveService));
}
