import 'package:flutter/material.dart';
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

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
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
  }

  @override
  Widget build(BuildContext context) {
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
                  ],
                ),
              ),
            ),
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
            ),
          ],
        ),
      ),
    );
  }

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
