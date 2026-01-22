part of 'settings_bloc.dart';

enum SettingsStatus { initial, loading, ready }

class SettingsState extends Equatable {
  final SettingsStatus status;
  final bool isDarkMode;
  final Color primaryColor;

  const SettingsState({
    required this.status,
    required this.isDarkMode,
    required this.primaryColor,
  });

  factory SettingsState.initial() => SettingsState(
        status: SettingsStatus.initial,
        isDarkMode: false,
        primaryColor: AppTheme.palette.first,
      );

  SettingsState copyWith({
    SettingsStatus? status,
    bool? isDarkMode,
    Color? primaryColor,
  }) {
    return SettingsState(
      status: status ?? this.status,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      primaryColor: primaryColor ?? this.primaryColor,
    );
  }

  @override
  List<Object?> get props => [status, isDarkMode, primaryColor];
}
