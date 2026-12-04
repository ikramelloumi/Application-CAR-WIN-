import 'package:flutter/material.dart';
import '../models/reminder.dart';
<<<<<<< HEAD
import '../models/user.dart';
import '../routes/app_routes.dart';
import '../services/auth_service.dart';
import '../services/reminder_service.dart';
import '../utils/constants.dart';
import '../widgets/reminder_card.dart';
import 'auth/login_screen.dart';

/// Espace personnel : infos du profil, rappels (ListView), déconnexion.
class ProfileScreen extends StatefulWidget {
  final User user;
  const ProfileScreen({super.key, required this.user});
=======

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
<<<<<<< HEAD
  final _service = ReminderService();
  List<Reminder> _reminders = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await _service.forUser(widget.user.email);
    if (!mounted) return;
    setState(() {
      _reminders = list;
      _loading = false;
    });
  }

  Future<void> _delete(Reminder r) async {
    setState(() => _reminders.removeWhere((e) => e.id == r.id));
    await _service.delete(r); // supprime aussi la notification locale
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Rappel supprimé.')));
  }

  Future<void> _logout() async {
    await AuthService().logout();
    if (!mounted) return;
    AppRoutes.replaceAll(context, const LoginScreen());
=======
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
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final u = widget.user;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon espace'),
        actions: [
          IconButton(
            tooltip: 'Se déconnecter',
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(bottom: 24),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 38,
                  backgroundColor: AppColors.accent,
                  child: Text(u.initials,
                      style: const TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 10),
                Text(u.fullName,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                Text(u.email, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Mes rappels',
                  style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Balayez vers la gauche pour supprimer',
                  style: TextStyle(color: Colors.grey, fontSize: 12)),
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _reminders.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.notifications_off_outlined,
                                size: 60, color: Colors.grey),
                            SizedBox(height: 8),
                            Text('Aucun rappel programmé'),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _reminders.length,
                        itemBuilder: (context, i) => ReminderCard(
                          reminder: _reminders[i],
                          onDelete: () => _delete(_reminders[i]),
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
=======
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
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
