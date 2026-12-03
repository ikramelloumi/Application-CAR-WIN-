import 'package:flutter/material.dart';
import '../data/schedules_data.dart';
import '../models/bus_line.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  String _selectedDirection = 'Aller';
  String _selectedDayType = 'Jour ouvrable';

  final List<String> _directions = ['Aller', 'Retour'];
  final List<String> _dayTypes = ['Jour ouvrable', 'Samedi', 'Dimanche'];

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final BusLine? line = args is BusLine ? args : null;

    if (line == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Schedules')),
        body: const Center(child: Text('No line data available')),
      );
    }

    final List<String> times = schedulesData[line.id]?[_selectedDirection]?[_selectedDayType] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text('${line.number} - Schedules'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<String>(
              segments: _directions
                  .map((d) => ButtonSegment<String>(value: d, label: Text(d)))
                  .toList(),
              selected: {_selectedDirection},
              onSelectionChanged: (selection) {
                setState(() {
                  _selectedDirection = selection.first;
                });
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedDayType,
              decoration: const InputDecoration(
                labelText: 'Day Type',
                border: OutlineInputBorder(),
              ),
              items: _dayTypes
                  .map((day) => DropdownMenuItem(value: day, child: Text(day)))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedDayType = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: times.isEmpty
                  ? const Center(child: Text('No departures found'))
                  : ListView.separated(
                      itemCount: times.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final departureTime = times[index];
                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.schedule),
                            title: Text(departureTime),
                            trailing: const Icon(Icons.notifications_active_outlined),
                            onTap: () async {
                              final reminder = await Navigator.pushNamed(
                                context,
                                '/reminder',
                                arguments: {
                                  'line': line,
                                  'direction': _selectedDirection,
                                  'dayType': _selectedDayType,
                                  'departureTime': departureTime,
                                },
                              );
                              if (reminder != null && context.mounted) {
                                Navigator.pop(context, reminder);
                              }
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}