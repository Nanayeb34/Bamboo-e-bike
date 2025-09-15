import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int step = 0;
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  String userType = '';
  String language = 'en';
  bool accessibilityNeeds = false;
  bool notifications = true;
  String? school;

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _complete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', 'demo-token');
    await prefs.setString('user_name', nameCtrl.text.trim());
    if (school != null && school!.isNotEmpty) {
      await prefs.setString('user_school', school!);
    }
    await prefs.setString('bamboo_bike_user', {
      'name': nameCtrl.text.trim(),
      'email': emailCtrl.text.trim(),
      'userType': userType,
      'language': language,
      'accessibilityNeeds': accessibilityNeeds,
      'notifications': notifications,
      'school': school,
    }.toString());
    ref.read(authTokenProvider.notifier).state = 'demo-token';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFFDF5),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 8),
                      _buildIcon(),
                      const SizedBox(height: 8),
                      Text(_title(),
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF065F46))),
                      const SizedBox(height: 8),
                      _buildDots(),
                      const SizedBox(height: 16),
                      Flexible(child: _buildStepBody()),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: step == 0
                                  ? null
                                  : () => setState(() => step -= 1),
                              child: const Text('Back'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFF16A34A)),
                              onPressed: _canProceed()
                                  ? () async {
                                      if (step < 3) {
                                        setState(() => step += 1);
                                      } else {
                                        await _complete();
                                      }
                                    }
                                  : null,
                              child: Text(step == 3 ? 'Get Started' : 'Next'),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    switch (step) {
      case 0:
        return const Icon(Icons.eco, size: 48, color: Color(0xFF16A34A));
      case 1:
        return const Icon(Icons.group, size: 48, color: Color(0xFF16A34A));
      case 2:
        return const Icon(Icons.pedal_bike, size: 48, color: Color(0xFF16A34A));
      default:
        return const Icon(Icons.check_circle,
            size: 48, color: Color(0xFF16A34A));
    }
  }

  String _title() {
    switch (step) {
      case 0:
        return 'Welcome to Ghana Bamboo Bike';
      case 1:
        return 'Create Your Account';
      case 2:
        return 'Accessibility Preferences';
      default:
        return "You're All Set!";
    }
  }

  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < 4; i++)
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  i <= step ? const Color(0xFF16A34A) : const Color(0xFFCBD5E1),
            ),
          )
      ],
    );
  }

  Widget _buildStepBody() {
    switch (step) {
      case 0:
        return const Padding(
          padding: EdgeInsets.all(8),
          child: Text(
            'Sustainable bamboo bikes for your university journey. Accessible, affordable, and environmentally conscious.',
            textAlign: TextAlign.center,
          ),
        );
      case 1:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'University Email', hintText: 'student@university.edu.gh'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: userType.isEmpty ? null : userType,
              decoration: const InputDecoration(labelText: 'User Type'),
              items: const [
                DropdownMenuItem(value: 'student', child: Text('Student')),
                DropdownMenuItem(value: 'faculty', child: Text('Faculty')),
                DropdownMenuItem(value: 'staff', child: Text('Staff')),
              ],
              onChanged: (v) => setState(() => userType = v ?? ''),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: school,
              decoration: const InputDecoration(labelText: 'University / School'),
              items: const [
                DropdownMenuItem(value: 'University of Ghana', child: Text('University of Ghana')),
                DropdownMenuItem(value: 'KNUST', child: Text('KNUST')),
                DropdownMenuItem(value: 'University of Cape Coast', child: Text('University of Cape Coast')),
              ],
              onChanged: (v) => setState(() => school = v),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: language,
              decoration: const InputDecoration(labelText: 'Language Preference'),
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'fr', child: Text('French (Coming Soon)')),
                DropdownMenuItem(value: 'tw', child: Text('Twi (Coming Soon)')),
              ],
              onChanged: (v) => setState(() => language = v ?? 'en'),
            ),
          ],
        );
      case 2:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              value: accessibilityNeeds,
              onChanged: (v) => setState(() => accessibilityNeeds = v),
              title: const Text('Wheelchair Accessible Bikes Only'),
              subtitle: const Text('Show only accessible bike options'),
            ),
            SwitchListTile(
              value: notifications,
              onChanged: (v) => setState(() => notifications = v),
              title: const Text('Send me ride reminders and system updates'),
              subtitle: const Text(
                  'Stay informed about bike availability and service updates'),
            ),
          ],
        );
      default:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.pedal_bike, size: 64, color: Color(0xFF16A34A)),
            const SizedBox(height: 8),
            Text(
                'Welcome aboard, ${nameCtrl.text.isEmpty ? 'Rider' : nameCtrl.text}!',
                textAlign: TextAlign.center),
            const SizedBox(height: 8),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Quick Tips:',
                  style: TextStyle(fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 4),
            const Text(
                '• Find nearby stations on the map\n• Top up wallet with Mobile Money\n• Rate rides and report issues'),
          ],
        );
    }
  }

  bool _canProceed() {
    if (step == 1) {
      final email = emailCtrl.text.trim();
      return nameCtrl.text.trim().isNotEmpty && email.contains('@') && userType.isNotEmpty && (school != null && school!.isNotEmpty);
    }
    return true;
  }
}
