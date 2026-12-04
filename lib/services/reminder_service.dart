import '../models/reminder.dart';
import '../models/schedule.dart';
import '../models/user.dart';
import '../utils/constants.dart';
import '../utils/date_utils.dart';
import 'local_storage_service.dart';
import 'notification_service.dart';

/// Création, lecture et suppression des rappels.
class ReminderService {
  final _storage = LocalStorageService();

  /// Retourne un message d'erreur, ou null si le rappel est programmé.
  Future<String?> add(User user, Schedule s) async {
    final notifyAt = AppDateUtils.reminderTime(s.time);

    // Règle : on ne programme pas un rappel déjà passé
    if (!notifyAt.isAfter(DateTime.now())) {
      return 'L\'heure du rappel (${AppDateUtils.formatTime(notifyAt)}) est déjà passée.';
    }

    final all = await _storage.getReminders();
    final duplicate = all.any((r) =>
        r.userEmail == user.email &&
        r.lineNumber == s.line.number &&
        r.direction == s.direction &&
        r.departureTime == s.time &&
        !r.isPast);
    if (duplicate) return 'Ce rappel est déjà programmé.';

    final id = DateTime.now().millisecondsSinceEpoch % 2000000000;
    final reminder = Reminder(
      id: id,
      userEmail: user.email,
      lineNumber: s.line.number,
      routeLabel: s.routeLabel,
      direction: s.direction,
      dayType: s.dayType,
      departureTime: s.time,
      notifyAt: notifyAt,
    );
    all.add(reminder);
    await _storage.saveReminders(all);

    await NotificationService.instance.schedule(
      id: id,
      title: 'Bus ligne ${s.line.number} dans '
          '${AppConstants.reminderOffsetMinutes} min',
      body: '${s.routeLabel} • départ à ${s.time}',
      when: notifyAt,
    );
    return null;
  }

  Future<List<Reminder>> forUser(String email) async {
    final all = await _storage.getReminders();
    final mine = all.where((r) => r.userEmail == email).toList();
    mine.sort((a, b) => a.notifyAt.compareTo(b.notifyAt));
    return mine;
  }

  /// Supprime le rappel ET annule la notification locale.
  Future<void> delete(Reminder r) async {
    final all = await _storage.getReminders();
    all.removeWhere((e) => e.id == r.id);
    await _storage.saveReminders(all);
    await NotificationService.instance.cancel(r.id);
  }
}
