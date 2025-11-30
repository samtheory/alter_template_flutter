import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../router/routes.dart';

/// Route: /home
///
/// Main dashboard page after authentication.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push(AppRoutes.profile),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Welcome card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        child: Icon(
                          Icons.person,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome back!',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              'user@example.com',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Quick actions
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _QuickActionChip(
                icon: Icons.developer_mode,
                label: 'Dev Tools',
                onTap: () => context.push(AppRoutes.dev),
              ),
              _QuickActionChip(
                icon: Icons.palette,
                label: 'Theme',
                onTap: () => context.push(AppRoutes.devTheme),
              ),
              _QuickActionChip(
                icon: Icons.widgets,
                label: 'Components',
                onTap: () => context.push(AppRoutes.devComponents),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Features info
          Text(
            'Template Features',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          ..._features.map((feature) => _FeatureTile(feature: feature)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('FAB pressed!')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  const _QuickActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: onTap,
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.feature});

  final _Feature feature;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            feature.icon,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(feature.title),
        subtitle: Text(feature.description),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}

class _Feature {
  const _Feature({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

const _features = [
  _Feature(
    icon: Icons.architecture,
    title: 'DDD Architecture',
    description: 'Clean separation of concerns',
  ),
  _Feature(
    icon: Icons.sync_alt,
    title: 'State Management',
    description: 'Riverpod with code generation',
  ),
  _Feature(
    icon: Icons.route,
    title: 'Type-Safe Routing',
    description: 'Go Router with builder',
  ),
  _Feature(
    icon: Icons.cloud_sync,
    title: 'API Client',
    description: 'Dio + Retrofit with interceptors',
  ),
  _Feature(
    icon: Icons.storage,
    title: 'Local Storage',
    description: 'Hive database + secure storage',
  ),
  _Feature(
    icon: Icons.palette,
    title: 'Theming',
    description: 'Flex Color Scheme',
  ),
];
