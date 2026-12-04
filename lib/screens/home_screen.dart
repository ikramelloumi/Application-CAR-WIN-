import 'package:flutter/material.dart';
<<<<<<< HEAD
import '../models/user.dart';
import '../routes/app_routes.dart';
import '../services/data_service.dart';
import '../utils/constants.dart';
import '../widgets/line_card.dart';
import 'line_details_screen.dart';
import 'profile_screen.dart';
import 'schedule_screen.dart';

/// Accueil : liste des 3 lignes (StatelessWidget : interface statique).
class HomeScreen extends StatelessWidget {
  final User user;
  const HomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final lines = DataService().getLines();

=======
import '../data/lines_data.dart';
import '../models/bus_line.dart';
import '../models/reminder.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Reminder> _reminders = [];
  Map<String, String> _userInfo = {
    'firstName': 'Student',
    'lastName': 'CARWIN',
    'email': 'student@carwin.tn',
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      _userInfo = {
        'firstName': (args['firstName'] as String?)?.isNotEmpty == true
            ? args['firstName'] as String
            : _userInfo['firstName']!,
        'lastName': (args['lastName'] as String?)?.isNotEmpty == true
            ? args['lastName'] as String
            : _userInfo['lastName']!,
        'email': (args['email'] as String?)?.isNotEmpty == true
            ? args['email'] as String
            : _userInfo['email']!,
      };
    }
  }

  Future<void> _openLineDetails(BusLine line) async {
    final result = await Navigator.pushNamed(
      context,
      '/line-details',
      arguments: {
        'line': line,
        'reminders': _reminders,
      },
    );

    if (result is Reminder) {
      setState(() {
        _reminders.add(result);
      });
    }
  }

  Future<void> _openProfile() async {
    final updatedReminders = await Navigator.pushNamed(
      context,
      '/profile',
      arguments: {
        'user': _userInfo,
        'reminders': List<Reminder>.from(_reminders),
      },
    );

    if (updatedReminders is List<Reminder>) {
      setState(() {
        _reminders
          ..clear()
          ..addAll(updatedReminders);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
    return Scaffold(
      appBar: AppBar(
        title: const Text('CARWIN'),
        actions: [
          IconButton(
<<<<<<< HEAD
            tooltip: 'Mon espace',
            icon: const Icon(Icons.account_circle, size: 30),
            onPressed: () => AppRoutes.push(context, ProfileScreen(user: user)),
          ),
        ],
      ),
      body: Column(
        children: [
          // En-tête avec Stack
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 26),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Stack(
              children: [
                const Positioned(
                  right: 0,
                  child: Icon(Icons.directions_bus,
                      size: 70, color: Colors.white24),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Bonjour ${user.prenom} 👋',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Où allez-vous aujourd\'hui ?',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 8),
                    const Text('Astuce : appui long sur une ligne = horaires',
                        style:
                            TextStyle(color: Colors.white54, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: lines.length,
              itemBuilder: (context, i) {
                final line = lines[i];
                return LineCard(
                  line: line,
                  onTap: () => AppRoutes.push(
                      context, LineDetailsScreen(line: line, user: user)),
                  onLongPress: () => AppRoutes.push(
                      context, ScheduleScreen(line: line, user: user)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
=======
            icon: const Icon(Icons.person),
            onPressed: _openProfile,
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: busLinesData.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final BusLine line = busLinesData[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.directions_bus),
              title: Text(
                line.number,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(line.route),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _openLineDetails(line),
            ),
          );
        },
      ),
    );
  }
}
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
