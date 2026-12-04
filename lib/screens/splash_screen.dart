import 'package:flutter/material.dart';
<<<<<<< HEAD
import '../routes/app_routes.dart';
import '../services/auth_service.dart';
import '../utils/constants.dart';
import '../widgets/app_logo.dart';
import 'auth/login_screen.dart';
import 'home_screen.dart';

/// Écran de démarrage : logo + vérification de la session locale.
=======

>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
    _start();
  }

  Future<void> _start() async {
    await Future.delayed(const Duration(seconds: 2));
    final user = await AuthService().currentUser();
    if (!mounted) return;
    AppRoutes.replace(
      context,
      user != null ? HomeScreen(user: user) : const LoginScreen(),
=======
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    const bool isLoggedIn = false;
    Navigator.pushReplacementNamed(
      context,
      isLoggedIn ? '/home' : '/login',
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
<<<<<<< HEAD
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.primaryLight],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppLogo(size: 130),
            SizedBox(height: 20),
            Text('CARWIN',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4)),
            SizedBox(height: 6),
            Text('Vos horaires de bus, sans Internet',
                style: TextStyle(color: Colors.white70)),
            SizedBox(height: 40),
            CircularProgressIndicator(color: Colors.white),
=======
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.directions_bus,
              size: 72,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            const Text(
              'CARWIN',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(),
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
          ],
        ),
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
