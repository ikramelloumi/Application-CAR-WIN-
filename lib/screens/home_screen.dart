import 'package:flutter/material.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('CARWIN'),
        actions: [
          IconButton(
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