import 'package:flutter/material.dart';
import '../models/reminder.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, String> _user = {
    'firstName': 'Student',
    'lastName': 'CARWIN',
    'email': 'student@carwin.tn',
  };
  final List<Reminder> _reminders = [];
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      if (args['user'] is Map<String, String>) {
        _user = Map<String, String>.from(args['user'] as Map<String, String>);
      }
      if (args['reminders'] is List<Reminder>) {
        _reminders.addAll(args['reminders'] as List<Reminder>);
      }
    }
  }

  void _deleteReminder(String id) {
    setState(() {
      _reminders.removeWhere((item) => item.id == id);
    });
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          Navigator.pop(context, List<Reminder>.from(_reminders));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Personal Space'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context, List<Reminder>.from(_reminders));
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.account_circle, size: 40),
                  title: Text('${_user['firstName']} ${_user['lastName']}'),
                  subtitle: Text(_user['email'] ?? ''),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'My Reminders',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: _reminders.isEmpty
                    ? const Center(child: Text('No reminders scheduled'))
                    : ListView.separated(
                        itemCount: _reminders.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final r = _reminders[index];
                          return Card(
                            child: ListTile(
                              leading: const Icon(Icons.notifications),
                              title: Text('${r.lineNumber} - ${r.departureTime}'),
                              subtitle: Text(
                                '${r.direction} | Alert at ${_formatTime(r.reminderDateTime)}',
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => _deleteReminder(r.id),
                              ),
                            ),
                          );
                        },
                      ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}