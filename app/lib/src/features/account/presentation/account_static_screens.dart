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
  Widget build(BuildContext context) =>
      const StaticScreen(title: 'Safety', children: [
        ListTile(
            title: Text('Emergency Contacts'),
            subtitle: Text('Add campus security and personal contacts')),
        ListTile(
            title: Text('Share Live Location'), subtitle: Text('Coming soon')),
      ]);
}

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const StaticScreen(title: 'Login & Security', children: [
        ListTile(title: Text('Change Password'), subtitle: Text('Coming soon')),
        ListTile(
            title: Text('Two-Factor Authentication'),
            subtitle: Text('Coming soon')),
      ]);
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const StaticScreen(title: 'Privacy', children: [
        ListTile(
            title: Text('Data & Privacy Settings'),
            subtitle: Text('Manage data sharing preferences')),
      ]);
}

class ImpactScreen extends StatelessWidget {
  const ImpactScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const StaticScreen(title: 'Your Impact', children: [
        ListTile(
            title: Text('Environmental Stats'),
            subtitle: Text('CO₂ saved and distance')),
      ]);
}

class PlacesScreen extends StatelessWidget {
  const PlacesScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const StaticScreen(title: 'Saved Places', children: [
        ListTile(
            title: Text('Frequent Destinations'),
            subtitle: Text('Coming soon')),
      ]);
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const StaticScreen(title: 'Notifications', children: [
        SwitchListTile(
            value: true, onChanged: null, title: Text('Ride Reminders')),
        SwitchListTile(
            value: true, onChanged: null, title: Text('System Updates')),
      ]);
}

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const StaticScreen(title: 'Language', children: [
        ListTile(title: Text('English (Ghana)')),
        ListTile(title: Text('French (Coming Soon)')),
        ListTile(title: Text('Twi (Coming Soon)')),
      ]);
}

class AppPreferencesScreen extends StatelessWidget {
  const AppPreferencesScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const StaticScreen(title: 'App Preferences', children: [
        ListTile(title: Text('Theme'), subtitle: Text('Light / Dark / System')),
        ListTile(
            title: Text('Accessibility'),
            subtitle: Text('Text scaling and high contrast')),
      ]);
}
