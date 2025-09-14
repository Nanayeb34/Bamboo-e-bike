import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

class BikeBookingScreen extends ConsumerStatefulWidget {
  const BikeBookingScreen({super.key});

  @override
  ConsumerState<BikeBookingScreen> createState() => _BikeBookingScreenState();
}

class _BikeBookingScreenState extends ConsumerState<BikeBookingScreen> {
  String? selectedStationId;
  Map<String, dynamic>? selectedBike;
  double estimatedCost = 0;

  final stations = [
    {
      'id': 's1',
      'name': 'Library Station',
      'distance': '50m',
      'bikes': [
        {'id': 'B001', 'type': 'standard', 'battery': 85, 'accessible': false},
        {'id': 'B002', 'type': 'accessible', 'battery': 92, 'accessible': true},
        {'id': 'B003', 'type': 'standard', 'battery': 78, 'accessible': false},
      ]
    },
    {
      'id': 's2',
      'name': 'Science Block',
      'distance': '120m',
      'bikes': [
        {'id': 'B004', 'type': 'standard', 'battery': 95, 'accessible': false},
        {'id': 'B005', 'type': 'accessible', 'battery': 88, 'accessible': true},
      ]
    },
    {
      'id': 's3',
      'name': 'Student Center',
      'distance': '200m',
      'bikes': [
        {'id': 'B006', 'type': 'standard', 'battery': 72, 'accessible': false},
        {'id': 'B007', 'type': 'standard', 'battery': 89, 'accessible': false},
        {'id': 'B008', 'type': 'accessible', 'battery': 91, 'accessible': true},
        {'id': 'B009', 'type': 'accessible', 'battery': 76, 'accessible': true},
      ]
    }
  ];

  void onStationChanged(String? id) {
    setState(() {
      selectedStationId = id;
      selectedBike = null;
      estimatedCost = 0;
    });
  }

  void onBikeSelected(Map<String, dynamic> bike) {
    setState(() {
      selectedBike = bike;
      estimatedCost = 2.0 + (0.50 * 2); // 30-min example
    });
  }

  @override
  Widget build(BuildContext context) {
    final station = stations.firstWhere(
      (s) => s['id'] == selectedStationId,
      orElse: () => {},
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16A34A),
        foregroundColor: Colors.white,
        title: const Text('Book a Bike'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: const [
                    Icon(Icons.place, color: Color(0xFF16A34A)),
                    SizedBox(width: 8),
                    Text('Select Station',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                  ]),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: selectedStationId,
                    items: [
                      for (final s in stations)
                        DropdownMenuItem(
                          value: s['id'] as String,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(s['name'] as String),
                              Text(s['distance'] as String,
                                  style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                        )
                    ],
                    onChanged: onStationChanged,
                    decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Choose a bike station'),
                  )
                ],
              ),
            ),
          ),
          if (station.isNotEmpty) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Icon(Icons.pedal_bike, color: Color(0xFF16A34A)),
                      const SizedBox(width: 8),
                      Text('Available Bikes at ${station['name']}',
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ]),
                    const SizedBox(height: 8),
                    for (final bike in (station['bikes'] as List))
                      InkWell(
                        onTap: () =>
                            onBikeSelected(bike as Map<String, dynamic>),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selectedBike?['id'] == bike['id']
                                  ? const Color(0xFF16A34A)
                                  : const Color(0xFFE5E7EB),
                              width: selectedBike?['id'] == bike['id'] ? 2 : 1,
                            ),
                            color: selectedBike?['id'] == bike['id']
                                ? const Color(0xFFF0FDF4)
                                : null,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(children: [
                                    Text('Bike ${bike['id']}'),
                                    if (bike['accessible'] == true) ...[
                                      const SizedBox(width: 6),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFDBEAFE),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: const Text('♿ Accessible',
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF1D4ED8))),
                                      )
                                    ]
                                  ]),
                                  Row(children: [
                                    const Icon(Icons.bolt,
                                        size: 16, color: Color(0xFF16A34A)),
                                    const SizedBox(width: 4),
                                    Text('${bike['battery']}%'),
                                  ])
                                ],
                              ),
                              const SizedBox(height: 8),
                              const Text('Bamboo frame • Eco-friendly',
                                  style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                      )
                  ],
                ),
              ),
            ),
          ],
          if (selectedBike != null) ...[
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFFEFF6FF),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: const [
                      Icon(Icons.attach_money, color: Color(0xFF1D4ED8)),
                      SizedBox(width: 8),
                      Text('Pricing Estimate',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1D4ED8))),
                    ]),
                    const SizedBox(height: 8),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Base unlock fee'),
                          Text('GH₵ 2.00'),
                        ]),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Estimated ride (30 min)'),
                          Text('GH₵ 1.00'),
                        ]),
                    const Divider(),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total estimate'),
                          Text('GH₵ ${"${estimatedCost}"}',
                              style: const TextStyle(
                                  fontSize: 18, color: Color(0xFF1D4ED8))),
                        ]),
                    const SizedBox(height: 8),
                    const Text(
                        'Rate: GH₵ 0.50 per 15 minutes. No hidden fees. Cancel free within 5 minutes.',
                        style:
                            TextStyle(fontSize: 12, color: Color(0xFF1D4ED8)))
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF16A34A),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF16A34A)),
                    onPressed: () async {
                      final unlockCode = (100000 +
                              (DateTime.now().millisecondsSinceEpoch % 900000))
                          .toString();
                      await showDialog<void>(
                        context: context,
                        barrierDismissible: false,
                        builder: (ctx) {
                          return AlertDialog(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            title: const Text('Your Unlock Code'),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                      color: const Color(0xFFEFFDF5),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          unlockCode,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                              fontSize: 32, letterSpacing: 2),
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.copy),
                                        onPressed: () async {
                                          await Clipboard.setData(
                                              ClipboardData(text: unlockCode));
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content:
                                                      Text('Code copied')));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        '1. Go to bike station: ${station['name'] ?? ''}'),
                                    Text(
                                        '2. Find bike ${selectedBike?['id'] ?? ''}'),
                                    const Text(
                                        "3. Enter the code on the bike's display"),
                                    const Text(
                                        '4. Wait for the green light and unlock sound'),
                                  ],
                                )
                              ],
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(ctx).pop(),
                                child: const Text('Got it!'),
                              )
                            ],
                          );
                        },
                      );
                      if (!mounted) return;
                      Navigator.of(context).pushNamed('/ride', arguments: {
                        'bikeId': selectedBike!['id'],
                        'stationName': station['name'],
                        'unlockCode': unlockCode,
                        'startTime': DateTime.now().toIso8601String(),
                        'estimatedCost': estimatedCost,
                      });
                    },
                    child: const Text('Generate Unlock Code'),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
                'A unique code will be generated for you to enter into the bike',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF166534))),
          ]
        ],
      ),
    );
  }
}
