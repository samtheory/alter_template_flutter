import 'package:flutter/material.dart';

/// Route: /dev/theme
///
/// Theme colors and typography showcase.
class DevThemePage extends StatelessWidget {
  const DevThemePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Theme Showcase')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Colors section
          Text('Colors', style: textTheme.titleLarge),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ColorChip('Primary', colorScheme.primary, colorScheme.onPrimary),
              _ColorChip('Secondary', colorScheme.secondary, colorScheme.onSecondary),
              _ColorChip('Tertiary', colorScheme.tertiary, colorScheme.onTertiary),
              _ColorChip('Error', colorScheme.error, colorScheme.onError),
              _ColorChip('Surface', colorScheme.surface, colorScheme.onSurface),
              _ColorChip('Primary Container', colorScheme.primaryContainer, colorScheme.onPrimaryContainer),
              _ColorChip('Secondary Container', colorScheme.secondaryContainer, colorScheme.onSecondaryContainer),
            ],
          ),
          const SizedBox(height: 32),

          // Typography section
          Text('Typography', style: textTheme.titleLarge),
          const SizedBox(height: 16),
          Text('Display Large', style: textTheme.displayLarge),
          Text('Display Medium', style: textTheme.displayMedium),
          Text('Display Small', style: textTheme.displaySmall),
          const Divider(),
          Text('Headline Large', style: textTheme.headlineLarge),
          Text('Headline Medium', style: textTheme.headlineMedium),
          Text('Headline Small', style: textTheme.headlineSmall),
          const Divider(),
          Text('Title Large', style: textTheme.titleLarge),
          Text('Title Medium', style: textTheme.titleMedium),
          Text('Title Small', style: textTheme.titleSmall),
          const Divider(),
          Text('Body Large', style: textTheme.bodyLarge),
          Text('Body Medium', style: textTheme.bodyMedium),
          Text('Body Small', style: textTheme.bodySmall),
          const Divider(),
          Text('Label Large', style: textTheme.labelLarge),
          Text('Label Medium', style: textTheme.labelMedium),
          Text('Label Small', style: textTheme.labelSmall),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _ColorChip extends StatelessWidget {
  const _ColorChip(this.name, this.color, this.onColor);

  final String name;
  final Color color;
  final Color onColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(name, style: TextStyle(color: onColor, fontSize: 12)),
    );
  }
}
