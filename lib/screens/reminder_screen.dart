import 'package:flutter/material.dart';
<<<<<<< HEAD
import '../models/schedule.dart';
import '../models/user.dart';
import '../services/reminder_service.dart';
import '../utils/constants.dart';
import '../utils/date_utils.dart';
import '../widgets/custom_button.dart';

/// Confirmation d'un rappel (reçoit un objet Schedule par le constructeur).
class ReminderScreen extends StatefulWidget {
  final Schedule schedule;
  final User user;
  const ReminderScreen({super.key, required this.schedule, required this.user});
=======
import '../models/bus_line.dart';
import '../models/reminder.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
<<<<<<< HEAD
  bool _loading = false;

  Future<void> _confirm() async {
    setState(() => _loading = true);
    final error =
        await ReminderService().add(widget.user, widget.schedule);
    if (!mounted) return;
    setState(() => _loading = false);

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(error ?? '✅ Rappel programmé avec succès !'),
      backgroundColor: error == null ? Colors.green : Colors.red,
    ));
    if (error == null) {
      // Retour à l'accueil (premier écran de la pile)
      Navigator.popUntil(context, (route) => route.isFirst);
    }
=======
  DateTime _computeReminderDateTime(String departureTime) {
    final now = DateTime.now();
    final parts = departureTime.split(':');
    final hour = int.tryParse(parts[0]) ?? now.hour;
    final minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;

    final departureDateTime = DateTime(
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    return departureDateTime.subtract(const Duration(minutes: 15));
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final s = widget.schedule;
    final notifyAt = AppDateUtils.reminderTime(s.time);

    return Scaffold(
      appBar: AppBar(title: const Text('Confirmer le rappel')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor: s.line.color,
                      child: Text(s.line.number,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 12),
                    Text(s.routeLabel,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w600)),
                    Text(AppConstants.dayTypes[s.dayType] ?? '',
                        style: const TextStyle(color: Colors.grey)),
                    const Divider(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _info(Icons.directions_bus, 'Départ', s.time),
                        _info(Icons.notifications_active, 'Notification',
                            AppDateUtils.formatTime(notifyAt)),
                      ],
                    ),
=======
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is! Map<String, dynamic> || args['line'] is! BusLine) {
      return Scaffold(
        appBar: AppBar(title: const Text('Reminder Confirmation')),
        body: const Center(child: Text('Missing reminder details')),
      );
    }

    final BusLine line = args['line'] as BusLine;
    final String direction = args['direction'] as String? ?? 'Aller';
    final String dayType = args['dayType'] as String? ?? 'Jour ouvrable';
    final String departureTime = args['departureTime'] as String? ?? '08:00';

    final DateTime reminderDateTime = _computeReminderDateTime(departureTime);
    final bool isPast = reminderDateTime.isBefore(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminder Confirmation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Line: ${line.number}'),
                    const SizedBox(height: 8),
                    Text('Direction: $direction ($dayType)'),
                    const SizedBox(height: 8),
                    Text('Departure Time: $departureTime'),
                    const SizedBox(height: 8),
                    Text('Notification Time (-15 min): ${_formatTime(reminderDateTime)}'),
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
                  ],
                ),
              ),
            ),
<<<<<<< HEAD
            const SizedBox(height: 14),
            const Text(
              'Vous serez notifié 15 minutes avant le départ.',
              style: TextStyle(color: Colors.grey),
            ),
            const Spacer(),
            CustomButton(
              label: 'Confirmer le rappel',
              icon: Icons.alarm_add,
              isLoading: _loading,
              onPressed: _confirm,
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
=======
            const SizedBox(height: 16),
            if (isPast)
              const Text(
                'Reminder time has already passed for today.',
                style: TextStyle(color: Colors.red),
              ),
            const Spacer(),
            FilledButton(
              onPressed: isPast
                  ? null
                  : () {
                      final newReminder = Reminder(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        lineNumber: line.number,
                        route: line.route,
                        direction: direction,
                        dayType: dayType,
                        departureTime: departureTime,
                        reminderDateTime: reminderDateTime,
                      );
                      Navigator.pop(context, newReminder);
                    },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('Confirm Reminder'),
              ),
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
            ),
          ],
        ),
      ),
    );
  }
<<<<<<< HEAD

  Widget _info(IconData icon, String label, String value) => Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 30),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ],
      );
}
=======
}
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
