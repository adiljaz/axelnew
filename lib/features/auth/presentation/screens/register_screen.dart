import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:forinterview/core/ui/image_picker_sheet.dart';
import 'package:forinterview/features/auth/presentation/bloc/auth_bloc.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterBloc(),
      child: const RegisterView(),
    );
  }
}

class RegisterBloc extends Cubit<RegisterState> {
  RegisterBloc() : super(const RegisterState());

  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _passwordController = TextEditingController();

  GlobalKey<FormState> get formKey => _formKey;
  TextEditingController get usernameController => _usernameController;
  TextEditingController get fullNameController => _fullNameController;
  TextEditingController get passwordController => _passwordController;

  Future<void> pickAvatar(ImageSource source) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: source, imageQuality: 70);
    if (file != null) {
      emit(state.copyWith(avatarPath: file.path));
    }
  }

  void onDateChanged(DateTime? date) {
    emit(state.copyWith(dob: date));
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  void submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    if (state.dob == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select date of birth.')),
      );
      return;
    }
    context.read<AuthBloc>().add(AuthEvent.registerRequested(
          username: _usernameController.text.trim(),
          fullName: _fullNameController.text.trim(),
          password: _passwordController.text.trim(),
          dateOfBirth: state.dob!,
          avatarPath: state.avatarPath,
        ));
  }

  @override
  Future<void> close() {
    _usernameController.dispose();
    _fullNameController.dispose();
    _passwordController.dispose();
    return super.close();
  }
}

class RegisterState extends Equatable {
  final DateTime? dob;
  final String? avatarPath;
  final bool isPasswordVisible;

  const RegisterState({
    this.dob,
    this.avatarPath,
    this.isPasswordVisible = false,
  });

  RegisterState copyWith({
    DateTime? dob,
    String? avatarPath,
    bool? isPasswordVisible,
  }) {
    return RegisterState(
      dob: dob ?? this.dob,
      avatarPath: avatarPath ?? this.avatarPath,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    );
  }

  @override
  List<Object?> get props => [dob, avatarPath, isPasswordVisible];
}

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;
    final aspectRatio = screenWidth / screenHeight;
    final isTablet = aspectRatio > 0.6;
    final isSmallScreen = screenWidth < 400;
    final isLargeScreen = screenWidth > 800;
    final keyboardHeight = mediaQuery.viewInsets.bottom;
    
    // Responsive sizing based on screen dimensions
    final cardWidth = isLargeScreen 
        ? screenWidth * 0.5
        : isTablet 
            ? screenWidth * 0.7
            : screenWidth * 0.9;
    final horizontalPadding = isLargeScreen 
        ? 32.0
        : isTablet 
            ? 24.0
            : 16.0;
    final verticalPadding = screenHeight < 600 
        ? 16.0
        : screenHeight < 800 
            ? 20.0
            : 32.0;
    final cardPadding = isLargeScreen 
        ? 32.0
        : isTablet 
            ? 24.0
            : 20.0;
    final avatarSize = isLargeScreen 
        ? 60.0
        : isTablet 
            ? 50.0
            : 40.0;
    final fontSize = isLargeScreen 
        ? 1.2
        : isSmallScreen 
            ? 0.9
            : 1.0;
    final spacing = isLargeScreen 
        ? 24.0
        : isTablet 
            ? 20.0
            : 16.0;
    final buttonHeight = isLargeScreen 
        ? 56.0
        : isTablet 
            ? 52.0
            : 48.0;
    final iconSize = isLargeScreen 
        ? 24.0
        : isTablet 
            ? 22.0
            : 20.0;
    final borderRadius = isLargeScreen 
        ? 16.0
        : isTablet 
            ? 14.0
            : 12.0;
    
    // Adjust for keyboard
    final bottomPadding = keyboardHeight > 0 ? keyboardHeight + 20 : 0;
    
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        return BlocBuilder<RegisterBloc, RegisterState>(
          builder: (context, registerState) {
            final registerBloc = context.read<RegisterBloc>();
            
            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.tertiary,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: cardWidth),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding, 
                          vertical: verticalPadding,
                        ),
                        child: Container(
                          padding: EdgeInsets.all(cardPadding),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 40,
                                offset: const Offset(0, 20),
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            padding: EdgeInsets.only(bottom: bottomPadding + 10),
                            child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(cardPadding * 0.8),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Theme.of(context).colorScheme.primary,
                                          Theme.of(context).colorScheme.primary.withOpacity(0.8),
                                        ],
                                      ),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                                          blurRadius: 20,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      Icons.person_add_outlined,
                                      size: avatarSize,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(height: spacing),
                                  Text(
                                    'Create Account',
                                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      fontSize: (28 * fontSize).roundToDouble(),
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: spacing * 0.5),
                                  Text(
                                    'Sign up to get started',
                                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: (16 * fontSize).roundToDouble(),
                                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: spacing * 1.5),
                                  Center(
                                    child: Stack(
                                      alignment: Alignment.bottomRight,
                                      children: [
                                        CircleAvatar(
                                          radius: avatarSize,
                                          backgroundImage: registerState.avatarPath == null
                                              ? null
                                              : FileImage(File(registerState.avatarPath!)),
                                          child: registerState.avatarPath == null
                                              ? Icon(Icons.person, size: avatarSize)
                                              : null,
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.camera_alt),
                                          onPressed: () => showImagePickerSheet(
                                            context: context,
                                            onSelected: registerBloc.pickAvatar,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: spacing),
                                  Form(
                                    key: registerBloc.formKey,
                                    child: Column(
                                      children: [
                                        TextFormField(
                                          controller: registerBloc.usernameController,
                                          decoration: InputDecoration(
                                            labelText: 'Username',
                                            prefixIcon: const Icon(Icons.person_outline),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(borderRadius),
                                            ),
                                            contentPadding: EdgeInsets.symmetric(
                                              horizontal: cardPadding * 0.8,
                                              vertical: cardPadding * 0.6,
                                            ),
                                          ),
                                          validator: (value) =>
                                              value == null || value.trim().length < 3
                                                  ? 'Minimum 3 characters'
                                                  : null,
                                        ),
                                        SizedBox(height: spacing),
                                        TextFormField(
                                          controller: registerBloc.fullNameController,
                                          decoration: InputDecoration(
                                            labelText: 'Full name',
                                            prefixIcon: const Icon(Icons.badge_outlined),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(borderRadius),
                                            ),
                                            contentPadding: EdgeInsets.symmetric(
                                              horizontal: cardPadding * 0.8,
                                              vertical: cardPadding * 0.6,
                                            ),
                                          ),
                                          validator: (value) => value == null || value.trim().isEmpty
                                              ? 'Full name required'
                                              : null,
                                        ),
                                        SizedBox(height: spacing),
                                        TextFormField(
                                          controller: registerBloc.passwordController,
                                          obscureText: !registerState.isPasswordVisible,
                                          decoration: InputDecoration(
                                            labelText: 'Password',
                                            prefixIcon: const Icon(Icons.lock_outline),
                                            suffixIcon: IconButton(
                                              icon: Icon(
                                                registerState.isPasswordVisible
                                                    ? Icons.visibility_off
                                                    : Icons.visibility,
                                              ),
                                              onPressed: () => registerBloc.togglePasswordVisibility(),
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(borderRadius),
                                            ),
                                            contentPadding: EdgeInsets.symmetric(
                                              horizontal: cardPadding * 0.8,
                                              vertical: cardPadding * 0.6,
                                            ),
                                          ),
                                          validator: (value) =>
                                              value == null || value.trim().length < 6
                                                  ? 'Minimum 6 characters'
                                                  : null,
                                        ),
                                        SizedBox(height: spacing),
                                        ListTile(
                                          contentPadding: EdgeInsets.zero,
                                          leading: const Icon(Icons.calendar_today_outlined),
                                          title: Text(
                                            registerState.dob == null
                                                ? 'Date of birth'
                                                : 'DOB: ${registerState.dob!.toLocal().toString().split(' ').first}',
                                            style: TextStyle(fontSize: (16 * fontSize).roundToDouble()),
                                          ),
                                          trailing: const Icon(Icons.chevron_right),
                                          onTap: () async {
                                            final picked = await showDatePicker(
                                              context: context,
                                              firstDate: DateTime(1950),
                                              lastDate: DateTime.now(),
                                              initialDate: registerState.dob ?? DateTime(2000),
                                            );
                                            registerBloc.onDateChanged(picked);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: spacing),
                                  if (authState.errorMessage != null)
                                    Container(
                                      padding: EdgeInsets.all(cardPadding * 0.6),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).colorScheme.errorContainer,
                                        borderRadius: BorderRadius.circular(borderRadius),
                                        border: Border.all(
                                          color: Theme.of(context).colorScheme.error,
                                          width: 1,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.error_outline,
                                            color: Theme.of(context).colorScheme.error,
                                            size: iconSize,
                                          ),
                                          SizedBox(width: spacing * 0.5),
                                          Expanded(
                                            child: Text(
                                              authState.errorMessage!,
                                              style: TextStyle(
                                                color: Theme.of(context).colorScheme.onErrorContainer,
                                                fontSize: (14 * fontSize).roundToDouble(),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  SizedBox(height: spacing),
                                  SizedBox(
                                    width: double.infinity,
                                    height: buttonHeight,
                                    child: ElevatedButton(
                                      onPressed: authState.status == AuthStatus.loading
                                          ? null
                                          : () => registerBloc.submit(context),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Theme.of(context).colorScheme.primary,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(borderRadius),
                                        ),
                                      ),
                                      child: authState.status == AuthStatus.loading
                                          ? SizedBox(
                                              height: iconSize,
                                              width: iconSize,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                              ),
                                            )
                                          : Text(
                                              'Sign Up',
                                              style: TextStyle(
                                                fontSize: (18 * fontSize).roundToDouble(),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                    ),
                                  ),
                                  SizedBox(height: spacing),
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text(
                                      'Already have an account? Sign in',
                                      style: TextStyle(
                                        fontSize: (14 * fontSize).roundToDouble(),
                                        color: Theme.of(context).colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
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
