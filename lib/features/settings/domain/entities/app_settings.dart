import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppSettings extends Equatable {
  final bool isDarkMode;
  final Color primaryColor;

  const AppSettings({required this.isDarkMode, required this.primaryColor});

  AppSettings copyWith({bool? isDarkMode, Color? primaryColor}) {
    return AppSettings(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      primaryColor: primaryColor ?? this.primaryColor,
    );
  }

  @override
  List<Object?> get props => [isDarkMode, primaryColor];
}
