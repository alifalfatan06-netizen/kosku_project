// ============================================================
// splash_screen.dart  -  CEK TOKEN SAAT APLIKASI DIBUKA
// PEMILIK: ANGGOTA 1 (Ketua)
// Auto-login: jika token masih tersimpan, langsung ke home (nilai tambah).
// ============================================================
import 'package:flutter/material.dart';

import '../../services/auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final loggedIn = await AuthService.isLoggedIn();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, loggedIn ? '/home' : '/login');
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
