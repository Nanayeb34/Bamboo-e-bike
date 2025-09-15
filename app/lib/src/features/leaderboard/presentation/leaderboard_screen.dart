import 'package:flutter/material.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  String tab = 'week';

  List<Map<String, dynamic>> getData() {
    if (tab == 'week') {
      return [
        {
          'name': 'Kwame Asante',
          'distance': 45.2,
          'rides': 12,
          'co2': 22.6,
          'university': 'University of Ghana',
          'avatar': '👨🏾'
        },
        {
          'name': 'Ama Osei',
          'distance': 38.7,
          'rides': 10,
          'co2': 19.4,
          'university': 'KNUST',
          'avatar': '👩🏾'
        },
        {
          'name': 'Kofi Mensah',
          'distance': 35.1,
          'rides': 9,
          'co2': 17.6,
          'university': 'University of Cape Coast',
          'avatar': '👨🏾'
        },
        {
          'name': 'You',
          'distance': 28.9,
          'rides': 8,
          'co2': 14.5,
          'university': 'University of Ghana',
          'avatar': '🚴🏾‍♂️'
        },
      ];
    }
    if (tab == 'month') {
      return [
        {
          'name': 'Ama Osei',
          'distance': 156.8,
          'rides': 42,
          'co2': 78.4,
          'university': 'KNUST',
          'avatar': '👩🏾'
        },
        {
          'name': 'Kwame Asante',
          'distance': 148.3,
          'rides': 38,
          'co2': 74.2,
          'university': 'University of Ghana',
          'avatar': '👨🏾'
        },
        {
          'name': 'You',
          'distance': 125.6,
          'rides': 32,
          'co2': 62.8,
          'university': 'University of Ghana',
          'avatar': '🚴🏾‍♂️'
        },
      ];
    }
    return [
      {
        'name': 'Kwame Asante',
        'distance': 892.5,
        'rides': 245,
        'co2': 446.3,
        'university': 'University of Ghana',
        'avatar': '👨🏾'
      },
      {
        'name': 'Ama Osei',
        'distance': 834.7,
        'rides': 228,
        'co2': 417.4,
        'university': 'KNUST',
        'avatar': '👩🏾'
      },
      {
        'name': 'You',
        'distance': 567.3,
        'rides': 152,
        'co2': 283.7,
        'university': 'University of Ghana',
        'avatar': '🚴🏾‍♂️'
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final data = getData();
    final podium = List<Map<String, dynamic>>.from(data.take(3));
    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF16A34A), Color(0xFF15803D)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: const [
                      Icon(Icons.emoji_events, color: Colors.white),
                      SizedBox(width: 8),
                      Text('Leaderboard',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600)),
                    ]),
                    const SizedBox(height: 6),
                    const Text(
                        'Compete with friends and promote sustainable transport!',
                        style: TextStyle(color: Color(0xFFBBF7D0))),
                    const SizedBox(height: 10),
                    Card(
                      child: Row(children: [
                        _TabButton(
                            label: 'This Week',
                            selected: tab == 'week',
                            onTap: () => setState(() => tab = 'week')),
                        _TabButton(
                            label: 'This Month',
                            selected: tab == 'month',
                            onTap: () => setState(() => tab = 'month')),
                        _TabButton(
                            label: 'All Time',
                            selected: tab == 'all',
                            onTap: () => setState(() => tab = 'all')),
                      ]),
                    )
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _PodiumBlock(
                          position: 2,
                          user: podium[1],
                          height: 100,
                          colors: const [Color(0xFFD1D5DB), Color(0xFF9CA3AF)]),
                      const SizedBox(width: 16),
                      _PodiumBlock(
                          position: 1,
                          user: podium[0],
                          height: 120,
                          colors: const [Color(0xFFF59E0B), Color(0xFFD97706)]),
                      const SizedBox(width: 16),
                      _PodiumBlock(
                          position: 3,
                          user: podium[2],
                          height: 90,
                          colors: const [Color(0xFFFBBF24), Color(0xFFF59E0B)]),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Row(children: const [
                Icon(Icons.groups, color: Color(0xFF16A34A)),
                SizedBox(width: 8),
                Text('Full Rankings',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600))
              ]),
            ),
          ),
          SliverList.separated(
            itemBuilder: (context, i) {
              final u = data[i];
              final isYou = u['name'] == 'You';
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  color: isYou ? const Color(0xFFECFDF5) : null,
                  shape: RoundedRectangleBorder(
                    side: isYou
                        ? const BorderSide(color: Color(0xFFBBF7D0), width: 2)
                        : BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Text(u['avatar'] as String,
                        style: const TextStyle(fontSize: 24)),
                    title: Text(u['name'] as String,
                        overflow: TextOverflow.ellipsis),
                    subtitle: Text(u['university'] as String),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.pedal_bike,
                              color: Color(0xFF16A34A), size: 16),
                          const SizedBox(width: 4),
                          Text('${u['distance']} km',
                              style: const TextStyle(color: Color(0xFF16A34A))),
                        ]),
                        Row(mainAxisSize: MainAxisSize.min, children: [
                          Text('${u['rides']} rides • ',
                              style: const TextStyle(color: Colors.black87)),
                          const Icon(Icons.eco,
                              color: Color(0xFF16A34A), size: 14),
                          const SizedBox(width: 4),
                          Text('${u['co2']} kg',
                              style: const TextStyle(color: Colors.black87)),
                        ]),
                      ],
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemCount: data.length,
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          // Challenge Friends
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: const [
                      Icon(Icons.add, color: Color(0xFF16A34A)),
                      SizedBox(width: 8),
                      Text('Challenge Friends', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    ]),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search),
                            hintText: 'Search by username or email...',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(onPressed: () {}, child: const Icon(Icons.add))
                    ]),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)),
                      child: Row(children: const [
                        Icon(Icons.bolt, color: Color(0xFF1D4ED8)),
                        SizedBox(width: 8),
                        Expanded(child: Text('Weekly Challenge\nInvite friends to compete in weekly distance challenges and promote eco-friendly transport together!', style: TextStyle(color: Color(0xFF1D4ED8)))),
                      ]),
                    ),
                  ]),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          // Weekly Achievements
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                color: const Color(0xFFF0FDF4),
                shape: RoundedRectangleBorder(
                  side: const BorderSide(color: Color(0xFFBBF7D0)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Weekly Achievements', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    Row(children: const [
                      Expanded(child: _AchievementCard(icon: Icons.emoji_events, title: 'Top 5', subtitle: 'This week')),
                      SizedBox(width: 12),
                      Expanded(child: _AchievementCard(icon: Icons.spa, title: 'Eco Champion', subtitle: '14.5 kg CO₂')),
                      SizedBox(width: 12),
                      Expanded(child: _AchievementCard(icon: Icons.local_fire_department, title: 'Streak', subtitle: '5 days')),
                    ]),
                  ]),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton(
      {required this.label, required this.selected, required this.onTap});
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

class _PodiumBlock extends StatelessWidget {
  const _PodiumBlock(
      {required this.position,
      required this.user,
      required this.height,
      required this.colors});
  final int position;
  final Map<String, dynamic> user;
  final double height;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(user['avatar'] as String, style: const TextStyle(fontSize: 28)),
        const SizedBox(height: 6),
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
              width: 100,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(user['name'].toString().split(' ').first,
                      style: const TextStyle(color: Colors.white)),
                  Text('${user['distance']} km',
                      style: const TextStyle(color: Colors.white))
                ],
              ),
            ),
            Positioned(
              top: 6,
              child: Icon(
                Icons.military_tech,
                color: position == 1
                    ? const Color(0xFFFFD54F)
                    : (position == 2
                        ? const Color(0xFFBDBDBD)
                        : const Color(0xFFFFB74D)),
              ),
            )
          ],
        ),
      ],
    );
  }
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard({required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF16A34A), size: 36),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black87)),
      ],
    );
  }
}
