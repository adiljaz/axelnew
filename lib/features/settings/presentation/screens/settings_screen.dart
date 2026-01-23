import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forinterview/app/routes.dart';
import 'package:forinterview/core/theme/app_theme.dart';
import 'package:forinterview/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:forinterview/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:forinterview/features/todos/presentation/bloc/todo_bloc.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isSmall = constraints.maxWidth < 600;
            final horizontalPadding = isSmall ? 16.0 : 20.0;
            final verticalPadding = isSmall ? 12.0 : 20.0;
            final cardPadding = isSmall ? 16.0 : 20.0;
            final spacing = isSmall ? 10.0 : 12.0;
            final chipSize = isSmall ? 36.0 : 44.0;
            final chipSpacing = isSmall ? 8.0 : 10.0;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: verticalPadding),
              child: BlocConsumer<SettingsBloc, SettingsState>(
                listener: (context, state) {
                  if (state.status == SettingsStatus.ready) {
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            'Settings updated successfully!',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                  }
                },
                builder: (context, state) {
                  return ListView(
                    children: [
                      Card(
                        child: Padding(
                          padding: EdgeInsets.all(cardPadding),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Appearance',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: isSmall ? 16 : null,
                                ),
                              ),
                              SizedBox(height: spacing - 2),
                              SwitchListTile.adaptive(
                                contentPadding: EdgeInsets.zero,
                                value: state.isDarkMode,
                                onChanged: (value) => context
                                    .read<SettingsBloc>()
                                    .add(SettingsEvent.themeModeToggled(value)),
                                title: Text(
                                  'Dark mode',
                                  style: TextStyle(fontSize: isSmall ? 14 : null),
                                ),
                              ),
                              SizedBox(height: spacing - 2),
                              Text(
                                'Theme color',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: isSmall ? 16 : null,
                                ),
                              ),
                              SizedBox(height: spacing - 2),
                              Wrap(
                                spacing: chipSpacing,
                                runSpacing: chipSpacing,
                                children: AppTheme.palette
                                    .map((color) => InkWell(
                                          borderRadius: BorderRadius.circular(999),
                                          onTap: () => context
                                              .read<SettingsBloc>()
                                              .add(SettingsEvent.primaryColorChanged(color)),
                                          child: AnimatedContainer(
                                            duration: const Duration(milliseconds: 180),
                                            height: chipSize,
                                            width: chipSize,
                                            decoration: BoxDecoration(
                                              color: color,
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: state.primaryColor == color
                                                    ? Theme.of(context).colorScheme.onSurface
                                                    : Colors.transparent,
                                                width: 2,
                                              ),
                                            ),
                                            child: state.primaryColor == color
                                                ? Icon(
                                                    Icons.check,
                                                    color: Colors.white,
                                                    size: isSmall ? 18 : 24,
                                                  )
                                                : null,
                                          ),
                                        ))
                                    .toList(),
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Data',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: isSmall ? 16 : null,
                                ),
                              ),
                              SizedBox(height: spacing),
                              ElevatedButton.icon(
                                onPressed: () async {
                                  // Clear cache
                                  context
                                      .read<SettingsBloc>()
                                      .add(const SettingsEvent.clearCacheRequested());

                                  // Also refresh todo data
                                  context.read<TodoBloc>().add(const TodoEvent.refreshRequested());

                                  // Show success message
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Cache cleared successfully!',
                                        style: TextStyle(
                                          color: Theme.of(context).colorScheme.onPrimary,
                                        ),
                                      ),
                                      backgroundColor: Theme.of(context).colorScheme.primary,
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.delete_outline),
                                label: const Text('Clear cached data'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(context).colorScheme.errorContainer,
                                  foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Account',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: isSmall ? 16 : null,
                                ),
                              ),
                              SizedBox(height: spacing),
                              ElevatedButton.icon(
                                onPressed: () {
                                  context.read<AuthBloc>().add(const AuthEvent.logoutRequested());
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    AppRoutes.login,
                                    (_) => false,
                                  );
                                },
                                icon: const Icon(Icons.logout),
                                label: const Text('Logout'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
