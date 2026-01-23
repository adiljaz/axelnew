import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forinterview/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:forinterview/features/auth/presentation/bloc/login_bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LoginBloc()),
      ],
      child: const _LoginForm(),
    );
  }
}

class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
    
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, loginState) {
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
                  child: BlocListener<AuthBloc, AuthState>(
                    listener: (context, state) {
                      if (state.status == AuthStatus.authenticated) {
                        Navigator.pushReplacementNamed(context, '/home');
                      }
                    },
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(bottom: bottomPadding + 10),
                      child: Form(
                        key: _formKey,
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
                                Icons.lock_outline,
                                size: avatarSize,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: spacing),
                            Text(
                              'Welcome Back',
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontSize: (28 * fontSize).roundToDouble(),
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: spacing * 0.5),
                            Text(
                              'Sign in to continue',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontSize: (16 * fontSize).roundToDouble(),
                                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: spacing * 1.5),
                            TextFormField(
                              controller: _usernameController,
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
                              controller: _passwordController,
                              obscureText: !loginState.isPasswordVisible,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    loginState.isPasswordVisible
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () {
                                    context.read<LoginBloc>().add(const LoginPasswordVisibilityToggled());
                                  },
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
                            Row(
                              children: [
                                Checkbox(
                                  value: loginState.rememberMe,
                                  onChanged: (value) {
                                    context.read<LoginBloc>().add(LoginRememberMeToggled(value ?? false));
                                  },
                                ),
                                Text(
                                  'Remember me',
                                  style: TextStyle(fontSize: (16 * fontSize).roundToDouble()),
                                ),
                              ],
                            ),
                            SizedBox(height: spacing),
                            BlocBuilder<AuthBloc, AuthState>(
                              builder: (context, state) {
                                if (state.errorMessage != null)
                                  return Container(
                                    padding: EdgeInsets.all(cardPadding * 0.6),
                                    margin: EdgeInsets.only(bottom: spacing),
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
                                            state.errorMessage!,
                                            style: TextStyle(
                                              color: Theme.of(context).colorScheme.onErrorContainer,
                                              fontSize: (14 * fontSize).roundToDouble(),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                return const SizedBox.shrink();
                              },
                            ),
                            BlocBuilder<AuthBloc, AuthState>(
                              builder: (context, state) {
                                final isLocked = state.lockUntil != null && 
                                    DateTime.now().isBefore(state.lockUntil!);
                                
                                if (isLocked)
                                  return Container(
                                    padding: EdgeInsets.all(cardPadding * 0.6),
                                    margin: EdgeInsets.only(bottom: spacing),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.tertiaryContainer,
                                      borderRadius: BorderRadius.circular(borderRadius),
                                      border: Border.all(
                                        color: Theme.of(context).colorScheme.tertiary,
                                        width: 1,
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.timer_outlined,
                                              color: Theme.of(context).colorScheme.onTertiaryContainer,
                                              size: iconSize,
                                            ),
                                            SizedBox(width: spacing * 0.5),
                                            Expanded(
                                              child: Text(
                                                'Account temporarily locked',
                                                style: TextStyle(
                                                  color: Theme.of(context).colorScheme.onTertiaryContainer,
                                                  fontSize: (16 * fontSize).roundToDouble(),
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: spacing * 0.5),
                                        StreamBuilder(
                                          stream: Stream.periodic(const Duration(seconds: 1), (_) {
                                            final remaining = state.lockUntil!.difference(DateTime.now());
                                            return remaining.isNegative ? Duration.zero : remaining;
                                          }),
                                          builder: (context, snapshot) {
                                            final remaining = snapshot.data ?? Duration.zero;
                                            if (remaining.isNegative) {
                                              return const SizedBox.shrink();
                                            }
                                            return Text(
                                              'Please wait ${remaining.inMinutes}:${(remaining.inSeconds % 60).toString().padLeft(2, '0')} before trying again',
                                              style: TextStyle(
                                                color: Theme.of(context).colorScheme.onTertiaryContainer,
                                                fontSize: (12 * fontSize).roundToDouble(),
                                              ),
                                              textAlign: TextAlign.center,
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  );
                                
                                return SizedBox(
                                  width: double.infinity,
                                  height: buttonHeight,
                                  child: ElevatedButton(
                                    onPressed: (state.status == AuthStatus.loading || isLocked)
                                        ? null
                                        : () {
                                            if (_formKey.currentState!.validate()) {
                                              context.read<AuthBloc>().add(
                                                    AuthEvent.loginRequested(
                                                      username: _usernameController.text.trim(),
                                                      password: _passwordController.text.trim(),
                                                      rememberMe: loginState.rememberMe,
                                                    ),
                                                  );
                                            }
                                          },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Theme.of(context).colorScheme.primary,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(borderRadius),
                                      ),
                                    ),
                                    child: state.status == AuthStatus.loading
                                        ? SizedBox(
                                            height: iconSize,
                                            width: iconSize,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                            ),
                                          )
                                        : Text(
                                            'Sign In',
                                            style: TextStyle(
                                              fontSize: (18 * fontSize).roundToDouble(),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: spacing),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/register');
                              },
                              child: Text(
                                "Don't have an account? Sign up",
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
        ),
      ),
      );
    }
  );
  }
}
