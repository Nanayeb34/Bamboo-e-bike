import 'dart:async';

import 'package:flutter/material.dart';

class RideInProgressScreen extends StatefulWidget {
  const RideInProgressScreen({super.key, required this.args});
  final Map<String, dynamic> args;

  @override
  State<RideInProgressScreen> createState() => _RideInProgressScreenState();
}

class _RideInProgressScreenState extends State<RideInProgressScreen> {
  late DateTime startedAt;
  int durationMinutes = 0;
  double distanceKm = 0;
  double currentCost = 2.0;
  bool showUnlock = true;
  bool showFeedback = false;
  int rating = 0;
  String comment = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startedAt = DateTime.tryParse(widget.args['startTime'] as String? ?? '') ??
        DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      final mins =
          ((now.millisecondsSinceEpoch - startedAt.millisecondsSinceEpoch) ~/
              60000);
      setState(() {
        durationMinutes = mins;
        distanceKm += 0.005; // mock increment
        currentCost = 2.0 + (durationMinutes ~/ 15) * 0.5;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String formatTime(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return h > 0 ? '${h}h ${m}m' : '${m}m';
  }

  @override
  Widget build(BuildContext context) {
    final bikeId = widget.args['bikeId'] as String? ?? '';
    final stationName = widget.args['stationName'] as String? ?? '';
    final unlockCode = widget.args['unlockCode'] as String? ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16A34A),
        foregroundColor: Colors.white,
        title: const Text('Ride in Progress'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Chip(
                  label: Text('Active'),
                  avatar: Icon(Icons.flash_on, size: 16)),
              Text('Bike $bikeId • $stationName'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        const Icon(Icons.schedule, color: Color(0xFF16A34A)),
                        const SizedBox(height: 6),
                        Text(formatTime(durationMinutes),
                            style: const TextStyle(fontSize: 18)),
                        const Text('Duration',
                            style: TextStyle(color: Colors.grey))
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        const Icon(Icons.place, color: Color(0xFF16A34A)),
                        const SizedBox(height: 6),
                        Text('${distanceKm.toStringAsFixed(2)} km',
                            style: const TextStyle(fontSize: 18)),
                        const Text('Distance',
                            style: TextStyle(color: Colors.grey))
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        const Icon(Icons.attach_money,
                            color: Color(0xFF16A34A)),
                        const SizedBox(height: 6),
                        Text('GH₵ ${currentCost.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 18)),
                        const Text('Current Cost',
                            style: TextStyle(color: Colors.grey))
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: SizedBox(
              height: 192,
              child: Stack(children: const [
                ColoredBox(
                  color: Color(0xFFA7F3D0),
                  child: SizedBox.expand(),
                )
              ]),
            ),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: FilledButton.tonal(
                style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFDC2626),
                    foregroundColor: Colors.white),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Emergency'),
                      content: const Text(
                          'Campus security has been notified of your location.'),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('OK'))
                      ],
                    ),
                  );
                },
                child: const Column(
                    children: [Icon(Icons.phone), Text('Emergency')]),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF16A34A)),
                onPressed: () {
                  setState(() => showFeedback = true);
                },
                child: const Column(
                    children: [Icon(Icons.flag), Text('End Ride')]),
              ),
            ),
          ]),
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFFF7FEE7),
            child: const ListTile(
              leading:
                  Icon(Icons.warning_amber_rounded, color: Color(0xFFF59E0B)),
              title: Text('Safety Reminder'),
              subtitle: Text('Always wear a helmet and follow traffic rules.'),
            ),
          )
        ],
      ),
      floatingActionButton: showUnlock
          ? FloatingActionButton.extended(
              onPressed: () => setState(() => showUnlock = false),
              label: Row(children: [
                const Icon(Icons.lock_open),
                const SizedBox(width: 8),
                Text('Code: $unlockCode')
              ]),
            )
          : null,
    );
  }
}
