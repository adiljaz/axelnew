import 'package:forinterview/features/settings/domain/entities/app_settings.dart';

abstract class SettingsRepository {
  Future<AppSettings> loadSettings();
  Future<void> persistSettings(AppSettings settings);
  Future<void> clearCache();
}
