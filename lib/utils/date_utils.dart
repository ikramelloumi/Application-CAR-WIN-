import 'constants.dart';

/// Fonctions utilitaires pour les heures et la validation.
class AppDateUtils {
  /// Transforme "08:15" en DateTime d'aujourd'hui à 08:15.
  static DateTime todayAt(String hhmm) {
    final p = hhmm.split(':');
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day, int.parse(p[0]), int.parse(p[1]));
  }

  /// Heure du rappel = heure de départ - 15 minutes.
  static DateTime reminderTime(String hhmm) => todayAt(hhmm)
      .subtract(const Duration(minutes: AppConstants.reminderOffsetMinutes));

  static String formatTime(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  static String formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  /// Type de journée d'aujourd'hui.
  static String currentDayType() {
    final w = DateTime.now().weekday;
    if (w == DateTime.saturday) return 'samedi';
    if (w == DateTime.sunday) return 'dimanche';
    return 'ouvrable';
  }

  static bool isValidEmail(String s) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s.trim());
}
