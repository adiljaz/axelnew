import 'package:flutter/material.dart';
import 'package:forinterview/features/settings/domain/entities/app_settings.dart';

class AppSettingsModel extends AppSettings {
  const AppSettingsModel({required super.isDarkMode, required super.primaryColor});

  factory AppSettingsModel.fromMap(Map<String, dynamic> map) {
    return AppSettingsModel(
      isDarkMode: map['is_dark_mode'] as bool? ?? false,
      primaryColor: Color((map['primary_color'] as int?) ?? Colors.blue.value),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'is_dark_mode': isDarkMode,
      'primary_color': primaryColor.value,
    };
  }
}
