import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forinterview/core/theme/app_theme.dart';
import 'package:forinterview/features/settings/domain/entities/app_settings.dart';
import 'package:forinterview/features/settings/domain/repositories/settings_repository.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({required SettingsRepository settingsRepository})
      : _settingsRepository = settingsRepository,
        super(SettingsState.initial()) {
    on<SettingsLoadRequested>(_onLoadRequested);
    on<SettingsThemeModeToggled>(_onThemeModeToggled);
    on<SettingsPrimaryColorChanged>(_onPrimaryColorChanged);
    on<SettingsClearCacheRequested>(_onClearCacheRequested);
  }

  final SettingsRepository _settingsRepository;

  Future<void> _onLoadRequested(
    SettingsLoadRequested event,
    Emitter<SettingsState> emit,
  ) async {
    emit(state.copyWith(status: SettingsStatus.loading));
    final settings = await _settingsRepository.loadSettings();
    emit(state.copyWith(
      status: SettingsStatus.ready,
      isDarkMode: settings.isDarkMode,
      primaryColor: settings.primaryColor,
    ));
  }

  Future<void> _persist(Emitter<SettingsState> emit) async {
    final settings = AppSettings(
      isDarkMode: state.isDarkMode,
      primaryColor: state.primaryColor,
    );
    await _settingsRepository.persistSettings(settings);
  }

  Future<void> _onThemeModeToggled(
    SettingsThemeModeToggled event,
    Emitter<SettingsState> emit,
  ) async {
    emit(state.copyWith(isDarkMode: event.isDarkMode));
    await _persist(emit);
  }

  Future<void> _onPrimaryColorChanged(
    SettingsPrimaryColorChanged event,
    Emitter<SettingsState> emit,
  ) async {
    emit(state.copyWith(primaryColor: event.primaryColor));
    await _persist(emit);
  }

  Future<void> _onClearCacheRequested(
    SettingsClearCacheRequested event,
    Emitter<SettingsState> emit,
  ) async {
    emit(state.copyWith(status: SettingsStatus.loading));
    try {
      await _settingsRepository.clearCache();
      emit(state.copyWith(status: SettingsStatus.ready));
      // Show success message
    } catch (e) {
      emit(state.copyWith(status: SettingsStatus.ready));
      // Could emit error state here if needed
    }
  }
}
