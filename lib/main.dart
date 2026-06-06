// lib/main.dart
//
// ─────────────────────────────────────────────────────────────────────────────
//  LIBRA — App Entry Point
//
//  Boot order:
//    1. Load .env  →  API_HOST, API_PORT, API_BASE_PATH
//    2. Apply AppTheme.light   (single ThemeData object — Flutter's equivalent
//       of React's <ThemeProvider theme={...}>)
//    3. Mount LoginScreen as the initial route
//
//  Flutter theme system:
//    • AppTheme.light  is passed to MaterialApp(theme: ...).
//    • Every widget in the tree that calls Theme.of(context) gets the same object.
//    • To change the theme globally just swap AppTheme.light → AppTheme.dark
//      (or use a Riverpod/Provider notifier for runtime switching).
//    • Individual colour / text tokens live in AppColors & AppTextStyles
//      (lib/theme/app_theme.dart) — never hardcode colours in screens.
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'theme/app_theme.dart';
import 'screens/auth/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── 1. Load environment variables from assets/.env ──────────────────────
  await dotenv.load(fileName: '.env');

  // ── 2. Lock orientation to portrait (remove if tablets are supported) ───
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // ── 3. Status-bar style ──────────────────────────────────────────────────
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const LibraApp());
}

class LibraApp extends StatelessWidget {
  const LibraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Libra — Fast Rent Ecosystem',
      debugShowCheckedModeBanner: false,

      // ── Theme ─────────────────────────────────────────────────────────────
      // This is Flutter's equivalent of React's <ThemeProvider theme={appTheme}>.
      // AppTheme.light is defined in lib/theme/app_theme.dart and contains:
      //   • ColorScheme  (primary, surface, error …)
      //   • TextTheme    (DM Serif Display + DM Sans)
      //   • InputDecorationTheme
      //   • ElevatedButtonTheme, TextButtonTheme, CheckboxTheme, …
      // Access it anywhere with:  Theme.of(context).colorScheme.primary
      //                      or:  AppColors.primary  (direct const)
      theme: AppTheme.light,

      // ── Routes ────────────────────────────────────────────────────────────
      // For a production app, replace with go_router or auto_route.
      // For now, LoginScreen is always the entry point.
      home: const LoginScreen(),

      // Named routes (add screens here as the app grows)
      routes: {
        '/login': (_) => const LoginScreen(),
        // '/home':     (_) => const HomeScreen(),
        // '/profile':  (_) => const ProfileScreen(),
      },
    );
  }
}
