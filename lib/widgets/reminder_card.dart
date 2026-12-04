import 'package:flutter/material.dart';
import '../models/reminder.dart';
import '../utils/constants.dart';
import '../utils/date_utils.dart';

/// Carte d'un rappel. Balayage (swipe) vers la gauche ou icône = suppression.
class ReminderCard extends StatelessWidget {
  final Reminder reminder;
  final VoidCallback onDelete;

  const ReminderCard({
    super.key,
    required this.reminder,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final past = reminder.isPast;
    return Dismissible(
      key: ValueKey(reminder.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.only(right: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
            color: Colors.red, borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: past ? Colors.grey : AppColors.primary,
            child: Text(reminder.lineNumber,
                style: const TextStyle(color: Colors.white)),
          ),
          title: Text('Départ ${reminder.departureTime} • '
              '${AppConstants.dayTypes[reminder.dayType] ?? ''}'),
          subtitle: Text('${reminder.routeLabel}\n'
              '🔔 Rappel à ${AppDateUtils.formatTime(reminder.notifyAt)}'
              '${past ? '  (terminé)' : ''}'),
          isThreeLine: true,
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: onDelete,
          ),
        ),
      ),
    );
  }
}
