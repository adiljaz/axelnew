import 'package:flutter/material.dart';
import 'package:forinterview/core/storage/hive_service.dart';
import 'package:forinterview/features/settings/data/models/app_settings_model.dart';
import 'package:forinterview/features/settings/domain/entities/app_settings.dart';
import 'package:forinterview/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._hiveService);

  static const _settingsKey = 'app_settings';
  final HiveService _hiveService;

  @override
  Future<AppSettings> loadSettings() async {
    final raw = _hiveService.settingsBox.get(_settingsKey) as Map?;
    if (raw == null) {
      return AppSettingsModel(
        isDarkMode: false,
        primaryColor: Colors.blue,
      );
    }
    return AppSettingsModel.fromMap(Map<String, dynamic>.from(raw));
  }

  @override
  Future<void> persistSettings(AppSettings settings) async {
    final model = AppSettingsModel(
      isDarkMode: settings.isDarkMode,
      primaryColor: settings.primaryColor,
    );
    await _hiveService.settingsBox.put(_settingsKey, model.toMap());
  }

  @override
  Future<void> clearCache() async {
    await _hiveService.clearTodosCache();
  }
}
