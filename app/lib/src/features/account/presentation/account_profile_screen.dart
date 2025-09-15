import 'package:flutter/material.dart';

class AccountProfileScreen extends StatefulWidget {
  const AccountProfileScreen({super.key});

  @override
  State<AccountProfileScreen> createState() => _AccountProfileScreenState();
}

class _AccountProfileScreenState extends State<AccountProfileScreen> {
  bool editing = false;
  final nameCtrl = TextEditingController(text: 'User Name');
  final emailCtrl = TextEditingController(text: 'user@university.edu.gh');
  String userType = 'student';
  String? school = 'University of Ghana';
  bool accessibilityNeeds = false;

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16A34A),
        foregroundColor: Colors.white,
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () => setState(() => editing = !editing),
            icon: Icon(editing ? Icons.save : Icons.edit),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(radius: 28, child: Icon(Icons.person)),
              title: Text(nameCtrl.text),
              subtitle: Text(userType),
              trailing: editing ? OutlinedButton(onPressed: () {}, child: const Text('Change Photo')) : null,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Full Name'),
                  enabled: editing,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(labelText: 'Email'),
                  enabled: editing,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: userType,
                  decoration: const InputDecoration(labelText: 'User Type'),
                  items: const [
                    DropdownMenuItem(value: 'student', child: Text('Student')),
                    DropdownMenuItem(value: 'faculty', child: Text('Faculty')),
                    DropdownMenuItem(value: 'staff', child: Text('Staff')),
                  ],
                  onChanged: editing ? (v) => setState(() => userType = v ?? 'student') : null,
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
                  onChanged: editing ? (v) => setState(() => school = v) : null,
                ),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              value: accessibilityNeeds,
              onChanged: editing ? (v) => setState(() => accessibilityNeeds = v) : null,
              title: const Text('Wheelchair Accessible Bikes Only'),
              subtitle: const Text('Show only accessible bike options'),
            ),
          ),
          if (editing)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(children: [
                Expanded(child: FilledButton(onPressed: () => setState(() => editing = false), child: const Text('Save Changes'))),
                const SizedBox(width: 8),
                Expanded(child: OutlinedButton(onPressed: () => setState(() => editing = false), child: const Text('Cancel'))),
              ]),
            )
        ],
      ),
    );
  }
}
