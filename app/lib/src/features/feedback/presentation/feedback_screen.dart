import 'package:flutter/material.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  String tab = 'rate';
  int rating = 0;
  final commentCtrl = TextEditingController();
  String issueType = '';
  final issueCtrl = TextEditingController();

  @override
  void dispose() {
    commentCtrl.dispose();
    issueCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16A34A),
        foregroundColor: Colors.white,
        title: const Text('Feedback & Support'),
      ),
      body: Column(
        children: [
          Row(children: [
            _Tab('Rate',
                selected: tab == 'rate',
                onTap: () => setState(() => tab = 'rate')),
            _Tab('Report',
                selected: tab == 'report',
                onTap: () => setState(() => tab = 'report')),
            _Tab('History',
                selected: tab == 'history',
                onTap: () => setState(() => tab = 'history')),
          ]),
          Expanded(child: _buildContent())
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (tab == 'rate') {
      return ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Rate Your Last Ride',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (int i = 1; i <= 5; i++)
            IconButton(
              onPressed: () => setState(() => rating = i),
              icon: Icon(Icons.star,
                  color: i <= rating ? Colors.amber : Colors.grey, size: 32),
            )
        ]),
        const SizedBox(height: 8),
        TextField(
          controller: commentCtrl,
          maxLines: 3,
          decoration: const InputDecoration(
              hintText: 'Tell us about your experience...',
              border: OutlineInputBorder()),
        ),
        const SizedBox(height: 8),
        FilledButton(
            onPressed: rating == 0 ? null : () {},
            child: const Text('Submit Rating'))
      ]);
    }
    if (tab == 'report') {
      return ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Report an Issue',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: issueType.isEmpty ? null : issueType,
          decoration: const InputDecoration(
              labelText: 'Issue Type', border: OutlineInputBorder()),
          items: const [
            DropdownMenuItem(value: 'bike_damage', child: Text('Bike Damage')),
            DropdownMenuItem(
                value: 'station_full', child: Text('Station Full')),
            DropdownMenuItem(value: 'app_bug', child: Text('App Bug')),
            DropdownMenuItem(
                value: 'payment_issue', child: Text('Payment Issue')),
            DropdownMenuItem(
                value: 'accessibility', child: Text('Accessibility Issue')),
            DropdownMenuItem(value: 'safety', child: Text('Safety Concern')),
            DropdownMenuItem(value: 'other', child: Text('Other')),
          ],
          onChanged: (v) => setState(() => issueType = v ?? ''),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: issueCtrl,
          maxLines: 4,
          decoration: const InputDecoration(
              hintText: 'Please describe the issue in detail...',
              border: OutlineInputBorder()),
        ),
        const SizedBox(height: 8),
        FilledButton(
            onPressed: issueType.isEmpty || issueCtrl.text.trim().isEmpty
                ? null
                : () {},
            child: const Text('Submit Issue Report')),
      ]);
    }
    return const Center(child: Text('No feedback yet'));
  }
}

class _Tab extends StatelessWidget {
  const _Tab(this.label, {required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(
                    color:
                        selected ? const Color(0xFF16A34A) : Colors.transparent,
                    width: 2)),
          ),
          child: Text(label,
              style: TextStyle(
                  color: selected ? const Color(0xFF16A34A) : Colors.grey)),
        ),
      ),
    );
  }
}
