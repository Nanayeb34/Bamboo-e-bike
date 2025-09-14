import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/providers.dart';
import 'features/home/presentation/dashboard_screen.dart';
import 'features/auth/presentation/onboarding_screen.dart';
import 'features/booking/presentation/bike_booking_screen.dart';
import 'features/ride/presentation/ride_in_progress_screen.dart';
import 'features/account/presentation/account_screen.dart';
import 'features/account/presentation/account_profile_screen.dart';
import 'features/account/presentation/account_wallet_screen.dart';
import 'features/history/presentation/ride_history_screen.dart';
import 'features/leaderboard/presentation/leaderboard_screen.dart';
import 'features/feedback/presentation/feedback_screen.dart';
import 'features/account/presentation/account_static_screens.dart';

class SoftTouchApp extends ConsumerStatefulWidget {
  const SoftTouchApp({super.key, this.initialToken});
  final String? initialToken;

  @override
  ConsumerState<SoftTouchApp> createState() => _SoftTouchAppState();
}

class _SoftTouchAppState extends ConsumerState<SoftTouchApp> {
  @override
  void initState() {
    super.initState();
    if (widget.initialToken != null && widget.initialToken!.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(authTokenProvider.notifier).state = widget.initialToken;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF16A34A),
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'SoftTouch',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16A34A),
          brightness: Brightness.dark,
        ),
      ),
      locale: const Locale('en'),
      supportedLocales: const [Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routes: {
        '/booking': (_) => const BikeBookingScreen(),
        '/account': (_) => const AccountScreen(),
        '/account/profile': (_) => const AccountProfileScreen(),
        '/account/wallet': (_) => const AccountWalletScreen(),
        '/feedback': (_) => const FeedbackScreen(),
        '/account/safety': (_) => const SafetyScreen(),
        '/account/security': (_) => const SecurityScreen(),
        '/account/privacy': (_) => const PrivacyScreen(),
        '/account/impact': (_) => const ImpactScreen(),
        '/account/places': (_) => const PlacesScreen(),
        '/account/notifications': (_) => const NotificationsScreen(),
        '/account/language': (_) => const LanguageScreen(),
        '/account/preferences': (_) => const AppPreferencesScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/ride') {
          final args = (settings.arguments as Map<String, dynamic>?) ?? {};
          return MaterialPageRoute(
              builder: (_) => RideInProgressScreen(args: args));
        }
        return null;
      },
      home: const _EntryGate(),
    );
  }
}

class _EntryGate extends ConsumerWidget {
  const _EntryGate();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final token = ref.watch(authTokenProvider);
    if (token == null) {
      return const _OnboardingEntry();
    }
    return const _HomeShell();
  }
}

class _OnboardingEntry extends StatelessWidget {
  const _OnboardingEntry();

  @override
  Widget build(BuildContext context) {
    return const OnboardingScreen();
  }
}

class _HomeShell extends StatefulWidget {
  const _HomeShell();

  @override
  State<_HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<_HomeShell> {
  int _index = 0;
  final _pages = const [
    DashboardScreen(),
    RideHistoryScreen(),
    LeaderboardScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(
              icon: Icon(Icons.emoji_events_outlined), label: 'Leaderboard'),
          NavigationDestination(
              icon: Icon(Icons.person_outline), label: 'Account'),
        ],
      ),
    );
  }
}
