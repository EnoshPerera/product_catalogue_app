import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../settings/presentation/bloc/theme_bloc.dart';

class CatalogueHeader extends StatelessWidget {
  const CatalogueHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Discover',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 4.h),
              Text(
                'Find something made for you',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        BlocSelector<ThemeBloc, ThemeState, ThemeMode>(
          selector: (state) => state.mode,
          builder: (context, themeMode) {
            return PopupMenuButton<ThemeMode>(
              tooltip: 'Choose theme',
              initialValue: themeMode,
              onSelected: (mode) =>
                  context.read<ThemeBloc>().add(ThemeModeChanged(mode)),
              icon: Icon(switch (themeMode) {
                ThemeMode.system => Icons.brightness_auto_rounded,
                ThemeMode.light => Icons.light_mode_rounded,
                ThemeMode.dark => Icons.dark_mode_rounded,
              }),
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: ThemeMode.system,
                  child: _ThemeOption(
                    icon: Icons.brightness_auto_rounded,
                    label: 'System default',
                  ),
                ),
                PopupMenuItem(
                  value: ThemeMode.light,
                  child: _ThemeOption(
                    icon: Icons.light_mode_rounded,
                    label: 'Light',
                  ),
                ),
                PopupMenuItem(
                  value: ThemeMode.dark,
                  child: _ThemeOption(
                    icon: Icons.dark_mode_rounded,
                    label: 'Dark',
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [Icon(icon, size: 20), const SizedBox(width: 12), Text(label)],
    );
  }
}
