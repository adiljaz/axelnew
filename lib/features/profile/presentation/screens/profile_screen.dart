import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:forinterview/core/ui/image_picker_sheet.dart';
import 'package:forinterview/features/auth/presentation/bloc/auth_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileBloc(),
      child: const ProfileView(),
    );
  }
}

class ProfileBloc extends Cubit<ProfileState> {
  ProfileBloc() : super(const ProfileState());

  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _fullNameController = TextEditingController();

  GlobalKey<FormState> get formKey => _formKey;
  TextEditingController get usernameController => _usernameController;
  TextEditingController get fullNameController => _fullNameController;

  void populate(AuthState authState) {
    final user = authState.user;
    if (user == null) return;
    _usernameController.text = user.username;
    _fullNameController.text = user.fullName;
    emit(state.copyWith(
      dob: user.dateOfBirth,
      avatarPath: user.avatarPath,
      isDirty: false,
    ));
  }

  double completeness() {
    int count = 0;
    if (_usernameController.text.trim().isNotEmpty) count++;
    if (_fullNameController.text.trim().isNotEmpty) count++;
    if (state.dob != null) count++;
    if (state.avatarPath != null) count++;
    return count / 4;
  }

  Future<void> pickAvatar(BuildContext context) async {
    await showImagePickerSheet(
      context: context,
      onSelected: (source) async {
        final picker = ImagePicker();
        final file = await picker.pickImage(source: source, imageQuality: 70);
        if (file != null) {
          emit(state.copyWith(
            avatarPath: file.path,
            isDirty: true,
          ));
        }
      },
    );
  }

  Future<bool> confirmDiscard(BuildContext context) async {
    if (!state.isDirty) return true;
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text('You have unsaved changes.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Discard')),
        ],
      ),
    );
    return result ?? false;
  }

  void save(BuildContext context, AuthState authState) {
    if (!_formKey.currentState!.validate() || state.dob == null) return;
    final user = authState.user;
    if (user == null) return;
    context.read<AuthBloc>().add(AuthEvent.profileUpdated(
          userId: user.id,
          username: _usernameController.text.trim(),
          fullName: _fullNameController.text.trim(),
          dateOfBirth: state.dob!,
          avatarPath: state.avatarPath,
        ));
    emit(state.copyWith(isDirty: false));
  }

  void onUsernameChanged(String value) {
    emit(state.copyWith(isDirty: true));
  }

  void onFullNameChanged(String value) {
    emit(state.copyWith(isDirty: true));
  }

  void onDateChanged(DateTime? date) {
    if (date != null) {
      emit(state.copyWith(
        dob: date,
        isDirty: true,
      ));
    }
  }

  @override
  Future<void> close() {
    _usernameController.dispose();
    _fullNameController.dispose();
    return super.close();
  }
}

class ProfileState extends Equatable {
  final DateTime? dob;
  final String? avatarPath;
  final bool isDirty;

  const ProfileState({
    this.dob,
    this.avatarPath,
    this.isDirty = false,
  });

  ProfileState copyWith({
    DateTime? dob,
    String? avatarPath,
    bool? isDirty,
  }) {
    return ProfileState(
      dob: dob ?? this.dob,
      avatarPath: avatarPath ?? this.avatarPath,
      isDirty: isDirty ?? this.isDirty,
    );
  }

  @override
  List<Object?> get props => [dob, avatarPath, isDirty];
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        return BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, profileState) {
            final profileBloc = context.read<ProfileBloc>();
            
            if (authState.user != null && profileBloc.usernameController.text.isEmpty && !profileState.isDirty) {
              profileBloc.populate(authState);
            }

            return WillPopScope(
              onWillPop: () => profileBloc.confirmDiscard(context),
              child: Scaffold(
                appBar: AppBar(title: const Text('Profile')),
                body: SafeArea(
                  child: Center(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final cardWidth = constraints.maxWidth < 640 ? constraints.maxWidth * 0.94 : 620.0;
                        final horizontalPadding = constraints.maxWidth < 640 ? 16.0 : 20.0;
                        final verticalPadding = constraints.maxHeight < 700 ? 12.0 : 20.0;
                        final cardPadding = constraints.maxWidth < 640 ? 16.0 : 20.0;
                        final avatarRadius = constraints.maxWidth < 640 ? 40 : 48;
                        final spacing = constraints.maxWidth < 640 ? 10.0 : 12.0;
                        final fieldSpacing = constraints.maxWidth < 640 ? 10.0 : 12.0;
                        return ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: cardWidth),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: verticalPadding),
                            child: Form(
                              key: profileBloc.formKey,
                              child: ListView(
                                children: [
                                  Card(
                                    child: Padding(
                                      padding: EdgeInsets.all(cardPadding),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Profile completeness',
                                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                                    fontSize: constraints.maxWidth < 640 ? 16 : null,
                                                  ),
                                                ),
                                                SizedBox(height: constraints.maxWidth < 640 ? 6 : 8),
                                                LinearProgressIndicator(value: profileBloc.completeness()),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: constraints.maxWidth < 640 ? 12 : 16),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: constraints.maxWidth < 640 ? 10 : 12,
                                              vertical: constraints.maxWidth < 640 ? 6 : 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Theme.of(context).colorScheme.primaryContainer,
                                              borderRadius: BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              '${(profileBloc.completeness() * 100).round()}%',
                                              style: TextStyle(
                                                color: Theme.of(context).colorScheme.onPrimaryContainer,
                                                fontSize: constraints.maxWidth < 640 ? 14 : null,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: spacing),
                                  Card(
                                    child: Padding(
                                      padding: EdgeInsets.all(cardPadding),
                                      child: Column(
                                        children: [
                                          Center(
                                            child: Stack(
                                              alignment: Alignment.bottomRight,
                                              children: [
                                                CircleAvatar(
                                                  radius: avatarRadius.toDouble(),
                                                  backgroundImage: profileState.avatarPath == null
                                                      ? null
                                                      : FileImage(File(profileState.avatarPath!)),
                                                  child: profileState.avatarPath == null
                                                      ? Icon(Icons.person, size: avatarRadius.toDouble())
                                                      : null,
                                                ),
                                                IconButton(
                                                  icon: const Icon(Icons.camera_alt),
                                                  onPressed: () => profileBloc.pickAvatar(context),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(height: fieldSpacing + 4),
                                          TextFormField(
                                            controller: profileBloc.usernameController,
                                            decoration: const InputDecoration(
                                              labelText: 'Username',
                                              prefixIcon: Icon(Icons.alternate_email),
                                            ),
                                            onChanged: profileBloc.onUsernameChanged,
                                            validator: (value) =>
                                                value == null || value.trim().length < 3
                                                    ? 'Minimum 3 characters'
                                                    : null,
                                          ),
                                          SizedBox(height: fieldSpacing),
                                          TextFormField(
                                            controller: profileBloc.fullNameController,
                                            decoration: const InputDecoration(
                                              labelText: 'Full name',
                                              prefixIcon: Icon(Icons.badge_outlined),
                                            ),
                                            onChanged: profileBloc.onFullNameChanged,
                                            validator: (value) => value == null || value.trim().isEmpty
                                                ? 'Full name required'
                                                : null,
                                          ),
                                          SizedBox(height: fieldSpacing),
                                          ListTile(
                                            contentPadding: EdgeInsets.zero,
                                            leading: const Icon(Icons.calendar_today_outlined),
                                            title: Text(
                                              profileState.dob == null
                                                  ? 'Date of birth'
                                                  : 'DOB: ${profileState.dob!.toLocal().toString().split(' ').first}',
                                              style: TextStyle(fontSize: constraints.maxWidth < 640 ? 14 : null),
                                            ),
                                            trailing: const Icon(Icons.chevron_right),
                                            onTap: () async {
                                              final picked = await showDatePicker(
                                                context: context,
                                                firstDate: DateTime(1950),
                                                lastDate: DateTime.now(),
                                                initialDate: profileState.dob ?? DateTime(2000),
                                              );
                                              profileBloc.onDateChanged(picked);
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: spacing),
                                  ElevatedButton(
                                    onPressed: authState.status == AuthStatus.loading ? null : () => profileBloc.save(context, authState),
                                    child: authState.status == AuthStatus.loading
                                        ? const SizedBox(
                                            height: 18,
                                            width: 18,
                                            child: CircularProgressIndicator(strokeWidth: 2),
                                          )
                                        : const Text('Save changes'),
                                  ),
                                  if (authState.errorMessage != null)
                                    Padding(
                                      padding: EdgeInsets.only(top: fieldSpacing),
                                      child: Text(
                                        authState.errorMessage!,
                                        style: TextStyle(
                                          color: Theme.of(context).colorScheme.error,
                                          fontSize: constraints.maxWidth < 640 ? 13 : null,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
