import 'package:flutter/material.dart';
import '../models/bus_line.dart';
import '../models/reminder.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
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
  }

  @override
  Widget build(BuildContext context) {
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
                  ],
                ),
              ),
            ),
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
            ),
          ],
        ),
      ),
    );
  }
}