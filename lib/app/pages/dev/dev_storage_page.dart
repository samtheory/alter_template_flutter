import 'package:flutter/material.dart';

import '../../../core/services/overlay_service.dart';
import '../../../core/services/storage_service.dart';

/// Route: /dev/storage
///
/// Local storage management page.
class DevStoragePage extends StatefulWidget {
  const DevStoragePage({super.key});

  @override
  State<DevStoragePage> createState() => _DevStoragePageState();
}

class _DevStoragePageState extends State<DevStoragePage> {
  String? _accessToken;
  String? _refreshToken;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTokens();
  }

  Future<void> _loadTokens() async {
    setState(() => _isLoading = true);
    _accessToken = await StorageService.getAccessToken();
    _refreshToken = await StorageService.getRefreshToken();
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Storage'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadTokens,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Tokens section
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.vpn_key),
                            const SizedBox(width: 8),
                            Text(
                              'Authentication Tokens',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _TokenRow(
                          label: 'Access Token',
                          value: _accessToken,
                        ),
                        const SizedBox(height: 8),
                        _TokenRow(
                          label: 'Refresh Token',
                          value: _refreshToken,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            FilledButton.icon(
                              onPressed: () async {
                                await StorageService.saveTokens(
                                  accessToken: 'mock_access_token_${DateTime.now().millisecondsSinceEpoch}',
                                  refreshToken: 'mock_refresh_token_${DateTime.now().millisecondsSinceEpoch}',
                                );
                                await _loadTokens();
                                OverlayService.showSuccess('Mock tokens saved');
                              },
                              icon: const Icon(Icons.save),
                              label: const Text('Set Mock Tokens'),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: () async {
                                await StorageService.clearTokens();
                                await _loadTokens();
                                OverlayService.showSuccess('Tokens cleared');
                              },
                              icon: const Icon(Icons.delete_outline),
                              label: const Text('Clear'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Danger zone
                Card(
                  color: Theme.of(context).colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.warning,
                              color: Theme.of(context).colorScheme.error,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Danger Zone',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: Theme.of(context).colorScheme.error,
                          ),
                          onPressed: () async {
                            final confirmed = await OverlayService.showConfirmDialog(
                              title: 'Clear All Storage',
                              message: 'This will delete all stored data including tokens, preferences, and cached data. Continue?',
                            );
                            if (confirmed == true) {
                              await StorageService.deleteAll();
                              await _loadTokens();
                              if (mounted) {
                                OverlayService.showSuccess('All storage cleared');
                              }
                            }
                          },
                          icon: const Icon(Icons.delete_forever),
                          label: const Text('Clear All Storage'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _TokenRow extends StatelessWidget {
  const _TokenRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            value ?? 'Not set',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontFamily: 'monospace',
                  color: value != null
                      ? Theme.of(context).colorScheme.onSurface
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
