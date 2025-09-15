import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/data/api_repository.dart';
import '../../../core/providers.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  bool accessibleOnly = false;

  @override
  Widget build(BuildContext context) {
    final stationsAsync = ref.watch(stationsProvider);
    final firstNameAsync = ref.watch(userFirstNameProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF16A34A), Color(0xFF15803D)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            firstNameAsync.when(
                              data: (name) => Text(
                                'Hello${name != null ? ', $name' : '!'}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              loading: () => const Text(
                                'Hello!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              error: (_, __) => const Text(
                                'Hello!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text('Ready for your next ride?',
                                style: TextStyle(color: Color(0xFFDCFCE7)))
                          ],
                        ),
                        Row(children: const [
                          Icon(Icons.eco, color: Colors.white),
                          SizedBox(width: 8),
                          Text('Ghana Bamboo Bike',
                              style: TextStyle(color: Colors.white)),
                        ])
                      ],
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: () => Navigator.of(context).pushNamed('/booking'),
                      borderRadius: BorderRadius.circular(12),
                      child: Card(
                        color: Colors.white.withOpacity(0.1),
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(color: Colors.white24),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Book a Ride',
                                  style: TextStyle(color: Colors.white)),
                              const SizedBox(height: 8),
                              Container(
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.white24),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Row(
                                  children: const [
                                    Icon(Icons.directions_bike, color: Colors.white70),
                                    SizedBox(width: 8),
                                    Expanded(
                                      child: Text('Select a bike station',
                                          style: TextStyle(color: Colors.white70)),
                                    ),
                                    Icon(Icons.keyboard_arrow_down, color: Colors.white70),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: SizedBox(
                      height: 192,
                      child: Stack(
                        children: [
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFA7F3D0), Color(0xFF86EFAC)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                          ),
                          const Center(
                              child: Text('Map (stub)',
                                  style: TextStyle(color: Colors.white70)))
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Station Status',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      Row(children: [
                        const Icon(Icons.accessible, size: 18, color: Color(0xFF1D4ED8)),
                        const SizedBox(width: 6),
                        const Text('Accessible only'),
                        Switch(
                          value: accessibleOnly,
                          onChanged: (v) => setState(() => accessibleOnly = v),
                          activeColor: const Color(0xFF16A34A),
                        ),
                      ])
                    ],
                  ),
                  const SizedBox(height: 8),
                  stationsAsync.when(
                    data: (stations) => Column(
                      children: [
                        for (final s in stations.where((s) => !accessibleOnly || (s.accessible ?? 0) > 0))
                          Card(
                            child: ListTile(
                              title: Text(s.name),
                              subtitle: Text('🚴 ${s.bikes}   ♿ ${s.accessible}'),
                              trailing: FilledButton(
                                onPressed: s.bikes == 0
                                    ? null
                                    : () => Navigator.of(context).pushNamed('/booking'),
                                style: s.bikes != 0
                                    ? FilledButton.styleFrom(
                                        backgroundColor: const Color(0xFF16A34A))
                                    : null,
                                child: Text(s.bikes == 0 ? 'Empty' : 'Book'),
                              ),
                            ),
                          ),
                        if (!stations.any((s) => s.name == 'Sports Complex'))
                          Card(
                            child: ListTile(
                              title: const Text('Sports Complex'),
                              subtitle: const Text('⏱ 350m    🚴 0 bikes    ♿ 0 accessible'),
                              trailing: FilledButton(
                                onPressed: null,
                                child: const Text('Empty'),
                              ),
                            ),
                          ),
                      ],
                    ),
                    loading: () => const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (e, st) => Center(
                      child: Column(
                        children: [
                          const Text('Failed to load stations'),
                          const SizedBox(height: 8),
                          OutlinedButton(
                            onPressed: () => ref.invalidate(stationsProvider),
                            child: const Text('Retry'),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    color: const Color(0xFFF0FDF4),
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(color: Color(0xFFBBF7D0)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const ListTile(
                      leading: CircleAvatar(
                          backgroundColor: Color(0xFF16A34A),
                          child: Icon(Icons.eco, color: Colors.white)),
                      title: Text('Your Environmental Impact',
                          style: TextStyle(color: Color(0xFF065F46))),
                      subtitle: Text(
                          'This month: 12.5 kg CO₂ saved • 45 km eco-friendly travel',
                          style: TextStyle(color: Color(0xFF047857))),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
