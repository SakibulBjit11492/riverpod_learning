import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/profile_provider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final notifier = ref.read(profileProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Name: ${profile.name}'),
            Text('Age: ${profile.age}'),
            Text('Dark mode: ${profile.isDarkMode}'),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(labelText: 'New name'),
              onChanged: notifier.changeName,
            ),
            ElevatedButton(
              onPressed: notifier.increaseAge,
              child: const Text('Age +1'),
            ),
            SwitchListTile(
              title: const Text('Dark mode'),
              value: profile.isDarkMode,
              onChanged: (_) => notifier.toggleTheme(),
            ),
          ],
        ),
      ),
    );
  }
}
