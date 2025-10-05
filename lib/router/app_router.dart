import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/presentation/layout/bottom_bar.dart';
import 'package:listly/presentation/pages/home/form/item_form_page.dart';
import 'package:listly/presentation/pages/home/detail/detail_item_page.dart';
import 'package:listly/presentation/pages/home/main/home_page.dart';
import 'package:listly/presentation/pages/lock/pin_lock_page.dart';
import 'package:listly/presentation/pages/lock/pin_setup_page.dart';
import 'package:listly/presentation/pages/settings/settings_page.dart';
import 'package:listly/presentation/pages/splash/splash_page.dart';
import 'package:listly/presentation/pages/stats/stats_page.dart';
import 'package:listly/presentation/providers/auth/auth_provider.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:provider/provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final GoRouter appRouter = GoRouter(
  navigatorKey: navigatorKey, 
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        return const SplashPage();
      },
    ),

    GoRoute(
      path: '/lockscreen',
      builder: (context, state) {
        final isVerification = state.uri.queryParameters['isVerification'] == 'true';
        
        return PinLockPage(
          isVerification: isVerification,
          onUnlock: () {
            if (isVerification) {
              context.pop(true);
            } else {
              context.read<AuthProvider>().unlock();
              context.go('/home');
            }
          },
        );
      },
    ),

    GoRoute(
      path: '/setup-pin',
      builder: (context, state) => const PinSetupPage(),
    ),

    ShellRoute(
      builder: (context, state, child) {
        return BottomBar(
          child: child
        ); 
      },
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomePage()
        ),
        GoRoute(
          path: '/stats',
          builder: (context, state) => const StatsPage()
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsPage()
        ),
      ]
    ),

    GoRoute(
      path: '/form',
      builder: (context, state) {
        final item = state.extra as ItemModel?;

        return ItemFormPage(item: item);
      },
    ),

    GoRoute(
      path: '/detail',
      builder: (context, state) {
        final item = state.extra as ItemModel;
        return DetailItemPage(item: item);
      },
    ),
  ],

  redirect: (context, state) {
    final settings = context.read<SettingsProvider>();
    final auth = context.read<AuthProvider>();

    if (!settings.isInitialized) {
      return null;
    }

    final isLockEnabled = settings.appLocked;
    final isUnlocked = auth.isUnlocked;
    
    final isVerification = state.uri.queryParameters['isVerification'] == 'true';

    final publicRoutes = ['/', '/lockscreen', '/setup-pin'];
    final isGoingToPublicRoute = publicRoutes.contains(state.matchedLocation);

    if (isLockEnabled && !isUnlocked) {
      if (!isGoingToPublicRoute) {
        return '/lockscreen';
      }
    }

    if (isUnlocked && state.matchedLocation == '/lockscreen' && !isVerification) {
      return '/home';
    }

    if (isUnlocked && state.matchedLocation == '/') {
        return '/home';
    }
    
    return null;
  },
);