import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/providers.dart';

final profileFutureProvider = FutureProvider(
  (ref) => ref.read(profileRepoProvider).me(),
);

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});
  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  bool _updating = false;

  @override
  Widget build(BuildContext context) {
    final asyncProfile = ref.watch(profileFutureProvider);
    return asyncProfile.when(
      data: (p) {
        _name.text = p['name'] ?? '';
        _email.text = p['email'] ?? '';
        return Scaffold(
          appBar: AppBar(title: const Text('Profile')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _name,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                TextField(
                  controller: _email,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _updating
                      ? null
                      : () async {
                          setState(() => _updating = true);
                          try {
                            await ref
                                .read(profileRepoProvider)
                                .updateMe(name: _name.text, email: _email.text);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Updated')),
                            );
                          } finally {
                            setState(() => _updating = false);
                          }
                        },
                  child: _updating
                      ? const CircularProgressIndicator()
                      : const Text('Save'),
                ),
              ],
            ),
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) =>
          const Scaffold(body: Center(child: Text('Error loading profile'))),
    );
  }
}
