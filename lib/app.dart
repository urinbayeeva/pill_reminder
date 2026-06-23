import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'core/theme/app_theme.dart';
import 'icons/app_icons.dart';
import 'providers/user_provider.dart';
import 'views/home/home_screen.dart';
import 'views/onboarding/onboarding_screen.dart';
import 'views/pills/pills_screen.dart';
import 'views/profile/profile_screen.dart';
import 'views/reminders/reminders_screen.dart';
import 'views/schedule/schedule_screen.dart';
import 'views/pills/add_pill_screen.dart';
import 'widgets/glass_bottom_nav.dart';

final _rootKey = GlobalKey<NavigatorState>();
final _shellKey = GlobalKey<NavigatorState>();

const _tabs = <({String path, AppIcon icon, String label})>[
  (path: '/home', icon: AppIcon.home, label: 'Bosh'),
  (path: '/schedule', icon: AppIcon.calendar, label: 'Jadval'),
  (path: '/pills', icon: AppIcon.capsule, label: 'Dorilar'),
  (path: '/profile', icon: AppIcon.user, label: 'Profil'),
];

class PillReminderApp extends ConsumerStatefulWidget {
  const PillReminderApp({super.key});

  @override
  ConsumerState<PillReminderApp> createState() => _PillReminderAppState();
}

class _PillReminderAppState extends ConsumerState<PillReminderApp> {
  late final GoRouter _router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/home',
    redirect: (context, state) {
      final hasName = ref.read(userNameProvider).isNotEmpty;
      final atOnboarding = state.matchedLocation == '/onboarding';
      if (!hasName) return atOnboarding ? null : '/onboarding';
      if (atOnboarding) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
      ShellRoute(
        navigatorKey: _shellKey,
        builder: (context, state, child) =>
            RootShell(location: state.matchedLocation, child: child),
        routes: [
          _tab('/home', const HomeScreen()),
          _tab('/pills', const PillsScreen()),
          _tab('/schedule', const ScheduleScreen()),
          _tab('/reminders', const RemindersScreen()),
          _tab('/profile', const ProfileScreen()),
        ],
      ),
    ],
  );

  static GoRoute _tab(String path, Widget screen) => GoRoute(
    path: path,
    pageBuilder: (_, _) => NoTransitionPage(child: screen),
  );

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (_, _) => MaterialApp.router(
        title: 'Pillab',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: _router,
        builder: (context, child) {
          final mq = MediaQuery.of(context);
          return MediaQuery(
            data: mq.copyWith(textScaler: const TextScaler.linear(1.0)),
            child: child!,
          );
        },
      ),
    );
  }
}

class RootShell extends StatelessWidget {
  const RootShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  int get _index {
    final i = _tabs.indexWhere((t) => location.startsWith(t.path));
    return i < 0 ? 0 : i;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(child: child),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: GlassBottomNav(
              index: _index,
              items: _tabs.map((t) => NavDestination(t.icon, t.label)).toList(),
              onTap: (i) {
                if (i != _index) context.go(_tabs[i].path);
              },
              onAdd: () => showAddPillSheet(context),
            ),
          ),
        ],
      ),
    );
  }
}
