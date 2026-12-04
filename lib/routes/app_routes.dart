import 'package:flutter/material.dart';

/// Petites fonctions de navigation (Navigator.push / pop).
class AppRoutes {
  /// Ouvre un écran par-dessus l'écran actuel.
  static Future<T?> push<T>(BuildContext context, Widget page) {
    return Navigator.push<T>(
        context, MaterialPageRoute(builder: (_) => page));
  }

  /// Remplace l'écran actuel.
  static void replace(BuildContext context, Widget page) {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => page));
  }

  /// Vide la pile de navigation et affiche un nouvel écran.
  static void replaceAll(BuildContext context, Widget page) {
    Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (_) => page), (route) => false);
  }
}
