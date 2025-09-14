import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/providers.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  Future<void> _signOut(WidgetRef ref, BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('bamboo_bike_user');
    ref.read(authTokenProvider.notifier).state = null;
    if (Navigator.canPop(context)) {
      Navigator.popUntil(context, (route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firstNameAsync = ref.watch(userFirstNameProvider);
    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF16A34A),
            padding: const EdgeInsets.all(16),
            child: SafeArea(
              bottom: false,
              child: Row(
                children: [
                  const CircleAvatar(
                      backgroundColor: Colors.white24,
                      radius: 24,
                      child: Icon(Icons.person, color: Colors.white)),
                  const SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    firstNameAsync.when(
                      data: (name) => Text(name ?? 'Rider',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 16)),
                      loading: () => const Text('Rider',
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                      error: (_, __) => const Text('Rider',
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                    const Text('student', style: TextStyle(color: Color(0xFFBBF7D0)))
                  ])
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Column(children: [
                    _MenuTile(
                      icon: Icons.person,
                      title: 'Profile',
                      subtitle: 'Personal information and preferences',
                      onTap: () =>
                          Navigator.of(context).pushNamed('/account/profile'),
                    ),
                    const Divider(height: 1),
                    _MenuTile(
                      icon: Icons.account_balance_wallet,
                      title: 'Wallet',
                      subtitle: 'Balance, payments, and transactions',
                      onTap: () =>
                          Navigator.of(context).pushNamed('/account/wallet'),
                    ),
                    const Divider(height: 1),
                    _MenuTile(
                      icon: Icons.shield,
                      title: 'Safety',
                      subtitle: 'Emergency contacts and safety settings',
                      onTap: () =>
                          Navigator.of(context).pushNamed('/account/safety'),
                    ),
                    const Divider(height: 1),
                    _MenuTile(
                      icon: Icons.lock,
                      title: 'Login & Security',
                      subtitle: 'Password and account security',
                      onTap: () =>
                          Navigator.of(context).pushNamed('/account/security'),
                    ),
                    const Divider(height: 1),
                    _MenuTile(
                      icon: Icons.visibility,
                      title: 'Privacy',
                      subtitle: 'Data and privacy settings',
                      onTap: () =>
                          Navigator.of(context).pushNamed('/account/privacy'),
                    ),
                    const Divider(height: 1),
                    _MenuTile(
                      icon: Icons.eco,
                      title: 'Your Impact',
                      subtitle: 'Environmental and health statistics',
                      onTap: () =>
                          Navigator.of(context).pushNamed('/account/impact'),
                    ),
                    const Divider(height: 1),
                    _MenuTile(
                      icon: Icons.place,
                      title: 'Saved Places',
                      subtitle: 'Frequent destinations',
                      onTap: () =>
                          Navigator.of(context).pushNamed('/account/places'),
                    ),
                    const Divider(height: 1),
                    _MenuTile(
                      icon: Icons.card_giftcard,
                      title: 'Refer Friends',
                      subtitle: 'Share and earn rewards',
                      onTap: () {},
                    ),
                  ]),
                ),
                const SizedBox(height: 12),
                Card(
                  child: Column(children: [
                    _MenuTile(
                      icon: Icons.notifications,
                      title: 'Notifications',
                      subtitle: 'Push notifications and alerts',
                      onTap: () => Navigator.of(context)
                          .pushNamed('/account/notifications'),
                    ),
                    const Divider(height: 1),
                    _MenuTile(
                      icon: Icons.language,
                      title: 'Language',
                      subtitle: 'English (Ghana)',
                      onTap: () =>
                          Navigator.of(context).pushNamed('/account/language'),
                    ),
                    const Divider(height: 1),
                    _MenuTile(
                      icon: Icons.settings,
                      title: 'App Preferences',
                      subtitle: 'Display and accessibility',
                      onTap: () => Navigator.of(context)
                          .pushNamed('/account/preferences'),
                    ),
                  ]),
                ),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    title: const Center(
                        child: Text('Sign Out',
                            style: TextStyle(color: Color(0xFFDC2626)))),
                    onTap: () => _signOut(ref, context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile(
      {required this.icon,
      required this.title,
      required this.subtitle,
      this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Colors.grey),
      title: Text(title),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
