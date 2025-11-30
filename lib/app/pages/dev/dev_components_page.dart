import 'package:flutter/material.dart';

/// Route: /dev/components
///
/// Reusable components showcase.
class DevComponentsPage extends StatelessWidget {
  const DevComponentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Components Showcase')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Buttons section
          Text('Buttons', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton(onPressed: () {}, child: const Text('Filled')),
              FilledButton.tonal(onPressed: () {}, child: const Text('Tonal')),
              OutlinedButton(onPressed: () {}, child: const Text('Outlined')),
              TextButton(onPressed: () {}, child: const Text('Text')),
              ElevatedButton(onPressed: () {}, child: const Text('Elevated')),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.favorite)),
              IconButton.filled(onPressed: () {}, icon: const Icon(Icons.add)),
              FloatingActionButton.small(onPressed: () {}, child: const Icon(Icons.edit)),
            ],
          ),
          const SizedBox(height: 32),

          // Input fields section
          Text('Input Fields', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          const TextField(decoration: InputDecoration(labelText: 'Standard Input')),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(labelText: 'With Helper', helperText: 'Helper text'),
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(labelText: 'With Error', errorText: 'Error message'),
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(labelText: 'With Icon', prefixIcon: Icon(Icons.search)),
          ),
          const SizedBox(height: 32),

          // Cards section
          Text('Cards', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(title: Text('Standard Card'), subtitle: Text('With ListTile')),
          ),
          const SizedBox(height: 8),
          Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: const Padding(padding: EdgeInsets.all(16), child: Text('Colored Card')),
          ),
          const SizedBox(height: 32),

          // Chips section
          Text('Chips', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              const Chip(label: Text('Chip')),
              ActionChip(label: const Text('Action'), onPressed: () {}),
              FilterChip(label: const Text('Filter'), selected: true, onSelected: (_) {}),
              InputChip(label: const Text('Input'), onDeleted: () {}),
            ],
          ),
          const SizedBox(height: 32),

          // Progress indicators section
          Text('Progress Indicators', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          const Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 24),
              Expanded(child: LinearProgressIndicator()),
            ],
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
