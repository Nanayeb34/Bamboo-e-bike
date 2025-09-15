import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/data/api_repository.dart';

class RideHistoryScreen extends ConsumerWidget {
  const RideHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ridesAsync = ref.watch(ridesProvider);
    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: const Color(0xFF16A34A),
            foregroundColor: Colors.white,
            title: const Text('Ride History'),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(0),
              child: Container(height: 8, color: const Color(0xFF16A34A)),
            ),
          ),
          SliverToBoxAdapter(
            child: ridesAsync.when(
              data: (rides) {
                final useDemo = rides.isEmpty;
                final list = useDemo ? _demoRides : rides;
                final totalDistance = list.fold<double>(0, (p, r) => p + ((r['distance'] ?? 0) as num).toDouble());
                final totalCost = list.fold<double>(0, (p, r) => p + ((r['costGhs'] ?? 0) as num).toDouble());
                final totalCO2 = list.fold<double>(0, (p, r) => p + ((r['co2Saved'] ?? 0) as num).toDouble());
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: const [
                                Icon(Icons.eco, color: Color(0xFF16A34A)),
                                SizedBox(width: 8),
                                Text('Your Journey Summary', style: TextStyle(fontWeight: FontWeight.w600)),
                              ]),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  _StatBlock(label: 'km traveled', value: totalDistance.toStringAsFixed(1)),
                                  const SizedBox(width: 16),
                                  _StatBlock(label: 'kg CO₂ saved', value: totalCO2.toStringAsFixed(1)),
                                  const SizedBox(width: 16),
                                  _StatBlock(label: 'total spent', value: 'GH₵ ${totalCost.toStringAsFixed(2)}'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (useDemo)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('${list.length} rides completed', style: const TextStyle(color: Colors.black54)),
                        ),
                      Row(children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.search),
                              hintText: 'Search by station or bike ID...',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: 'all',
                            items: const [
                              DropdownMenuItem(value: 'all', child: Text('All Rides')),
                              DropdownMenuItem(value: 'recent', child: Text('Last 7 Days')),
                              DropdownMenuItem(value: 'long', child: Text('Long Rides (>2km)')),
                              DropdownMenuItem(value: 'short', child: Text('Short Rides (≤2km)')),
                            ],
                            onChanged: (_) {},
                            decoration: const InputDecoration(isDense: true, border: OutlineInputBorder()),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: 'date',
                            items: const [
                              DropdownMenuItem(value: 'date', child: Text('Sort by Date')),
                              DropdownMenuItem(value: 'distance', child: Text('Sort by Distance')),
                              DropdownMenuItem(value: 'cost', child: Text('Sort by Cost')),
                            ],
                            onChanged: (_) {},
                            decoration: const InputDecoration(isDense: true, border: OutlineInputBorder()),
                          ),
                        ),
                      ]),
                      const SizedBox(height: 12),
                      for (final r in list)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _RideCard(ride: r),
                        )
                    ],
                  ),
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (e, st) => Padding(
                padding: const EdgeInsets.all(24),
                child: Column(children: [
                  const Text('Failed to load rides'),
                  const SizedBox(height: 8),
                  OutlinedButton(onPressed: () => ref.invalidate(ridesProvider), child: const Text('Retry')),
                ]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final _demoRides = <Map<String, dynamic>>[
  {
    'startedAt': DateTime.now().subtract(const Duration(days: 1, hours: 2)).toIso8601String(),
    'duration': 15,
    'distance': 1.2,
    'costGhs': 2.5,
    'co2Saved': 0.6,
    'rating': 5,
    'comment': 'Great ride, smooth and comfortable!',
    'stationName': 'Library Station',
    'bikeId': 'B001',
  },
  {
    'startedAt': DateTime.now().subtract(const Duration(days: 2, hours: 5)).toIso8601String(),
    'duration': 22,
    'distance': 2.1,
    'costGhs': 3.2,
    'co2Saved': 1.0,
    'rating': 4,
    'comment': '',
    'stationName': 'Student Center',
    'bikeId': 'B009',
  },
];

class _StatBlock extends StatelessWidget {
  const _StatBlock({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: const TextStyle(fontSize: 24, color: Color(0xFF16A34A))),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class _RideCard extends StatelessWidget {
  const _RideCard({required this.ride});
  final Map<String, dynamic> ride;

  @override
  Widget build(BuildContext context) {
    final started = DateTime.tryParse(ride['startedAt']?.toString() ?? '');
    final duration = (ride['duration'] ?? 0) as int;
    final distance = ((ride['distance'] ?? 0) as num).toDouble();
    final cost = ((ride['costGhs'] ?? 0) as num).toDouble();
    final co2 = ((ride['co2Saved'] ?? 0) as num).toDouble();
    final rating = (ride['rating'] ?? 0) as int;
    final comment = (ride['comment'] ?? '') as String;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                  const SizedBox(width: 6),
                  Text(started != null ? '${started.day} ${_mon(started.month)}, ${started.hour}:${started.minute.toString().padLeft(2, '0')}' : '-'),
                  const SizedBox(width: 8),
                  _Stars(rating: rating),
                ]),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('${distance.toStringAsFixed(1)} km', style: const TextStyle(color: Color(0xFF16A34A))),
                  Text('${duration}m', style: const TextStyle(color: Colors.grey, fontSize: 12))
                ])
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  const Icon(Icons.place, size: 14, color: Colors.grey),
                  const SizedBox(width: 6),
                  Text('From ${ride['stationName'] ?? 'Station'}'),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFFE5E7EB), borderRadius: BorderRadius.circular(8)),
                    child: Text('Bike ${ride['bikeId'] ?? ''}', style: const TextStyle(fontSize: 12)),
                  ),
                ]),
                Row(children: [
                  const Icon(Icons.attach_money, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('GH₵ ${cost.toStringAsFixed(2)}'),
                ])
              ],
            ),
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.eco, size: 14, color: Color(0xFF16A34A)),
              const SizedBox(width: 4),
              Text('${co2.toStringAsFixed(1)} kg CO₂'),
            ]),
            if (comment.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(6)),
                child: Text('"$comment"', style: const TextStyle(fontSize: 12, color: Colors.black87)),
              )
            ]
          ],
        ),
      ),
    );
  }

  String _mon(int m) => const ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][m-1];
}

class _Stars extends StatelessWidget {
  const _Stars({required this.rating});
  final int rating;
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      for (int i = 1; i <= 5; i++)
        Icon(Icons.star, size: 14, color: i <= rating ? Colors.amber : Colors.grey),
    ]);
  }
}
