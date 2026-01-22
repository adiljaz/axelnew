part of 'settings_bloc.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  const factory SettingsEvent.loadRequested() = SettingsLoadRequested;
  const factory SettingsEvent.themeModeToggled(bool isDarkMode) = SettingsThemeModeToggled;
  const factory SettingsEvent.primaryColorChanged(Color color) = SettingsPrimaryColorChanged;
  const factory SettingsEvent.clearCacheRequested() = SettingsClearCacheRequested;

  @override
  List<Object?> get props => [];
}

class SettingsLoadRequested extends SettingsEvent {
  const SettingsLoadRequested();
}

class SettingsThemeModeToggled extends SettingsEvent {
  final bool isDarkMode;

  const SettingsThemeModeToggled(this.isDarkMode);

  @override
  List<Object?> get props => [isDarkMode];
}

class SettingsPrimaryColorChanged extends SettingsEvent {
  final Color primaryColor;

  const SettingsPrimaryColorChanged(this.primaryColor);

  @override
  List<Object?> get props => [primaryColor];
}

class SettingsClearCacheRequested extends SettingsEvent {
  const SettingsClearCacheRequested();
}
