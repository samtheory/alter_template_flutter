import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/services/overlay_service.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../core/logging/app_logger.dart';
import '../../../../router/routes.dart';

/// Developer tools page
/// 
/// Only visible in debug mode. Provides tools for testing and debugging.
class DevPage extends StatelessWidget {
  const DevPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Only show in debug mode
    if (!kDebugMode) {
      return const Scaffold(
        body: Center(
          child: Text('Dev tools are only available in debug mode'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Developer Tools'),
      ),
      body: ListView(
        children: [
          _DevSection(
            title: 'UI Components',
            items: [
              _DevItem(
                icon: Icons.palette,
                title: 'Theme Showcase',
                subtitle: 'View all theme colors and typography',
                onTap: () => context.push(AppRoutes.devTheme),
              ),
              _DevItem(
                icon: Icons.widgets,
                title: 'Components',
                subtitle: 'View all reusable components',
                onTap: () => context.push(AppRoutes.devComponents),
              ),
            ],
          ),

          _DevSection(
            title: 'Services',
            items: [
              _DevItem(
                icon: Icons.cloud,
                title: 'Network',
                subtitle: 'Test API calls',
                onTap: () => context.push(AppRoutes.devNetwork),
              ),
              _DevItem(
                icon: Icons.storage,
                title: 'Storage',
                subtitle: 'View and manage local storage',
                onTap: () => context.push(AppRoutes.devStorage),
              ),
            ],
          ),

          _DevSection(
            title: 'Overlay Service',
            items: [
              _DevItem(
                icon: Icons.check_circle_outline,
                title: 'Show Success Toast',
                onTap: () {
                  OverlayService.showSuccess(
                    'Operation completed successfully!',
                    title: 'Success',
                  );
                },
              ),
              _DevItem(
                icon: Icons.error_outline,
                title: 'Show Error Toast',
                onTap: () {
                  OverlayService.showError(
                    'Something went wrong. Please try again.',
                    title: 'Error',
                  );
                },
              ),
              _DevItem(
                icon: Icons.warning_amber_outlined,
                title: 'Show Warning Toast',
                onTap: () {
                  OverlayService.showWarning(
                    'Please check your input.',
                    title: 'Warning',
                  );
                },
              ),
              _DevItem(
                icon: Icons.info_outline,
                title: 'Show Info Toast',
                onTap: () {
                  OverlayService.showInfo(
                    'New update available.',
                    title: 'Info',
                  );
                },
              ),
              _DevItem(
                icon: Icons.help_outline,
                title: 'Show Confirm Dialog',
                onTap: () async {
                  final result = await OverlayService.showConfirmDialog(
                    title: 'Confirm Action',
                    message: 'Are you sure you want to proceed?',
                    confirmText: 'Yes',
                    cancelText: 'No',
                  );
                  AppLogger.info('Dialog result: $result');
                },
              ),
              _DevItem(
                icon: Icons.crop_square,
                title: 'Show Bottom Sheet',
                onTap: () {
                  OverlayService.showBottomSheet(
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Bottom Sheet Content'),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              _DevItem(
                icon: Icons.hourglass_empty,
                title: 'Show Loading',
                onTap: () async {
                  OverlayService.showLoading(message: 'Loading...');
                  await Future.delayed(const Duration(seconds: 2));
                  OverlayService.hideLoading();
                },
              ),
            ],
          ),

          _DevSection(
            title: 'Logging',
            items: [
              _DevItem(
                icon: Icons.bug_report,
                title: 'Log Debug',
                onTap: () => AppLogger.debug('This is a debug message'),
              ),
              _DevItem(
                icon: Icons.info,
                title: 'Log Info',
                onTap: () => AppLogger.info('This is an info message'),
              ),
              _DevItem(
                icon: Icons.warning,
                title: 'Log Warning',
                onTap: () => AppLogger.warning('This is a warning message'),
              ),
              _DevItem(
                icon: Icons.error,
                title: 'Log Error',
                onTap: () => AppLogger.error(
                  'This is an error message',
                  error: Exception('Test exception'),
                ),
              ),
            ],
          ),

          _DevSection(
            title: 'Storage',
            items: [
              _DevItem(
                icon: Icons.vpn_key,
                title: 'View Tokens',
                onTap: () async {
                  final accessToken = await StorageService.getAccessToken();
                  final refreshToken = await StorageService.getRefreshToken();
                  if (context.mounted) {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Stored Tokens'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Access Token:'),
                            Text(accessToken ?? 'Not set'),
                            const SizedBox(height: 8),
                            Text('Refresh Token:'),
                            Text(refreshToken ?? 'Not set'),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
              _DevItem(
                icon: Icons.delete_outline,
                title: 'Clear All Storage',
                onTap: () async {
                  final confirmed = await OverlayService.showConfirmDialog(
                    title: 'Clear Storage',
                    message: 'This will clear all stored data. Continue?',
                  );
                  if (confirmed == true) {
                    await StorageService.deleteAll();
                    OverlayService.showSuccess('Storage cleared');
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DevSection extends StatelessWidget {
  final String title;
  final List<_DevItem> items;

  const _DevSection({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        ...items.map((item) => ListTile(
              leading: Icon(item.icon),
              title: Text(item.title),
              subtitle: item.subtitle != null ? Text(item.subtitle!) : null,
              trailing: const Icon(Icons.chevron_right),
              onTap: item.onTap,
            )),
        const Divider(),
      ],
    );
  }
}

class _DevItem {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _DevItem({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });
}
