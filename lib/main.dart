// ============================================================
// main.dart  -  TITIK MASUK APLIKASI
// PEMILIK: ANGGOTA 1 (Ketua)
// Hanya berisi runApp, MaterialApp, dan named routes
// (sesuai ketentuan: main.dart tidak boleh berisi halaman/API).
// ============================================================
import 'package:flutter/material.dart';

import 'screens/auth/login_screens.dart';
import 'screens/auth/splash_screen.dart';
import 'screens/home_screen.dart';
import 'services/api_service.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Jika API membalas 401 (token kedaluwarsa), paksa kembali ke login.
  ApiService.onUnauthorized = () {
    navigatorKey.currentState
        ?.pushNamedAndRemoveUntil('/login', (route) => false);
  };

  runApp(const KosKuApp());
}

class KosKuApp extends StatelessWidget {
  const KosKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosKu',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1F4E79)),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/login': (_) => const LoginScreen(),
        '/home': (_) => const HomeScreen(),
      },
    );
  }
}
