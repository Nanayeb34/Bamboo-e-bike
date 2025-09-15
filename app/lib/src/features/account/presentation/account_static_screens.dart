import 'package:flutter/material.dart';

class StaticScreen extends StatelessWidget {
  const StaticScreen({super.key, required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16A34A),
        foregroundColor: Colors.white,
        title: Text(title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: children,
      ),
    );
  }
}

class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});
  @override
  Widget build(BuildContext context) => const StaticScreen(title: 'Safety', children: [
        ListTile(title: Text('Emergency Contacts'), subtitle: Text('Add campus security and personal contacts')),
        ListTile(title: Text('Share Live Location'), subtitle: Text('Coming soon')),
      ]);
}

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});
  @override
  Widget build(BuildContext context) => const StaticScreen(title: 'Login & Security', children: [
        ListTile(title: Text('Change Password'), subtitle: Text('Coming soon')),
        ListTile(title: Text('Two-Factor Authentication'), subtitle: Text('Coming soon')),
      ]);
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});
  @override
  Widget build(BuildContext context) => const StaticScreen(title: 'Privacy', children: [
        ListTile(title: Text('Data & Privacy Settings'), subtitle: Text('Manage data sharing preferences')),
      ]);
}

class ImpactScreen extends StatelessWidget {
  const ImpactScreen({super.key});
  @override
  Widget build(BuildContext context) => StaticScreen(title: 'Your Impact', children: [
        Card(
          color: const Color(0xFFF0FDF4),
          shape: RoundedRectangleBorder(side: const BorderSide(color: Color(0xFFBBF7D0)), borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: const [
                Icon(Icons.eco, color: Color(0xFF16A34A)),
                SizedBox(width: 8),
                Text('This Month', style: TextStyle(fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 12),
              Row(children: const [
                _ImpactStat(value: '45', unit: 'km', label: 'distance rode'),
                SizedBox(width: 16),
                _ImpactStat(value: '22.5', unit: 'kg CO₂', label: 'emissions saved'),
                SizedBox(width: 16),
                _ImpactStat(value: '12', unit: 'rides', label: 'completed'),
              ]),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('Weekly Breakdown', style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height: 12),
              _PlaceholderChart(height: 120),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('Top Achievements', style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height: 8),
              ListTile(leading: Icon(Icons.emoji_events, color: Color(0xFF16A34A)), title: Text('Top 5 this week')), 
              ListTile(leading: Icon(Icons.spa, color: Color(0xFF16A34A)), title: Text('Eco Champion • 14.5 kg CO₂ saved')),
            ]),
          ),
        ),
      ]);
}

class PlacesScreen extends StatelessWidget {
  const PlacesScreen({super.key});
  @override
  Widget build(BuildContext context) => const StaticScreen(title: 'Saved Places', children: [
        ListTile(title: Text('Frequent Destinations'), subtitle: Text('Coming soon')),
      ]);
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) => const StaticScreen(title: 'Notifications', children: [
        SwitchListTile(value: true, onChanged: null, title: Text('Ride Reminders')),
        SwitchListTile(value: true, onChanged: null, title: Text('System Updates')),
      ]);
}

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});
  @override
  Widget build(BuildContext context) => const StaticScreen(title: 'Language', children: [
        ListTile(title: Text('English (Ghana)')),
        ListTile(title: Text('French (Coming Soon)')),
        ListTile(title: Text('Twi (Coming Soon)')),
      ]);
}

class AppPreferencesScreen extends StatelessWidget {
  const AppPreferencesScreen({super.key});
  @override
  Widget build(BuildContext context) => const StaticScreen(title: 'App Preferences', children: [
        ListTile(title: Text('Theme'), subtitle: Text('Light / Dark / System')),
        ListTile(title: Text('Accessibility'), subtitle: Text('Text scaling and high contrast')),
      ]);
}

class _ImpactStat extends StatelessWidget {
  const _ImpactStat({required this.value, required this.unit, required this.label});
  final String value;
  final String unit;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(fontSize: 24, color: Color(0xFF16A34A))),
        Text(unit, style: const TextStyle(color: Colors.black87)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ]),
    );
  }
}

class _PlaceholderChart extends StatelessWidget {
  const _PlaceholderChart({required this.height});
  final double height;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: const LinearGradient(colors: [Color(0xFFA7F3D0), Color(0xFF86EFAC)]),
      ),
      alignment: Alignment.center,
      child: const Text('Chart (stub)', style: TextStyle(color: Colors.white70)),
    );
  }
}
