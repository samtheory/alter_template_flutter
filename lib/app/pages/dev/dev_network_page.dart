import 'package:flutter/material.dart';

import '../../../core/services/overlay_service.dart';

/// Route: /dev/network
///
/// Network and API testing page.
class DevNetworkPage extends StatelessWidget {
  const DevNetworkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Network Test')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'API Testing',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Use this page to test API endpoints and network connectivity.',
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () async {
                      OverlayService.showLoading(message: 'Testing connection...');
                      await Future.delayed(const Duration(seconds: 1));
                      OverlayService.hideLoading();
                      OverlayService.showSuccess('Connection successful!');
                    },
                    icon: const Icon(Icons.wifi),
                    label: const Text('Test Connection'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mock API Calls',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.green),
                    title: const Text('GET /users'),
                    subtitle: const Text('Fetch user list'),
                    onTap: () {
                      OverlayService.showInfo('GET /users - Success');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.green),
                    title: const Text('POST /auth/login'),
                    subtitle: const Text('Login request'),
                    onTap: () {
                      OverlayService.showInfo('POST /auth/login - Success');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.error, color: Colors.red),
                    title: const Text('GET /error'),
                    subtitle: const Text('Simulated error'),
                    onTap: () {
                      OverlayService.showError('GET /error - 500 Internal Server Error');
                    },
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
