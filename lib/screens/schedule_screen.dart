import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:share_plus/share_plus.dart';
import '../models/bus_line.dart';
import '../models/schedule.dart';
import '../models/user.dart';
import '../routes/app_routes.dart';
import '../services/data_service.dart';
import '../services/reminder_service.dart';
import '../utils/constants.dart';
import '../utils/date_utils.dart';
import '../widgets/schedule_card.dart';
import 'reminder_screen.dart';

/// Horaires : Radio (direction), ChoiceChip (journée), Checkbox (filtre)
/// et GridView d'horaires avec gestes (tap / double tap / appui long).
class ScheduleScreen extends StatefulWidget {
  final BusLine line;
  final User user;
  const ScheduleScreen({super.key, required this.line, required this.user});
=======
import '../data/schedules_data.dart';
import '../models/bus_line.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
<<<<<<< HEAD
  final _data = DataService();
  final _reminders = ReminderService();

  String _direction = 'aller';
  String _dayType = AppDateUtils.currentDayType();
  bool _hidePast = false;

  bool get _isToday =>
      _dayType == AppDateUtils.currentDayType() || _dayType == 'ferie';

  bool _isPast(String t) =>
      _isToday && AppDateUtils.todayAt(t).isBefore(DateTime.now());

  Schedule _schedule(String time) => Schedule(
      line: widget.line, direction: _direction, dayType: _dayType, time: time);

  void _msg(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  /// Appui simple : écran de confirmation (modèle passé au constructeur).
  void _onTap(String time) {
    if (!_isToday) {
      _msg('Les rappels ne sont possibles que pour la journée d\'aujourd\'hui.');
      return;
    }
    AppRoutes.push(
        context, ReminderScreen(schedule: _schedule(time), user: widget.user));
  }

  /// Double appui : rappel rapide, sans confirmation.
  Future<void> _onDoubleTap(String time) async {
    if (!_isToday) {
      _msg('Les rappels ne sont possibles que pour la journée d\'aujourd\'hui.');
      return;
    }
    final error = await _reminders.add(widget.user, _schedule(time));
    if (!mounted) return;
    _msg(error ?? '✅ Rappel programmé pour ${AppDateUtils.formatTime(AppDateUtils.reminderTime(time))}');
  }

  /// Appui long : détails + partage.
  void _onLongPress(String time) {
    final s = _schedule(time);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Ligne ${s.line.number} • $time',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(s.routeLabel),
            Text(AppConstants.dayTypes[s.dayType] ?? ''),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () {
                Navigator.pop(ctx);
                Share.share(
                    'Bus ligne ${s.line.number} (${s.routeLabel}) à $time - ${AppConstants.dayTypes[s.dayType]}');
              },
              icon: const Icon(Icons.share),
              label: const Text('Partager cet horaire'),
=======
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
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
            ),
          ],
        ),
      ),
    );
  }
<<<<<<< HEAD

  @override
  Widget build(BuildContext context) {
    final all = _data.getTimes(widget.line.number, _direction, _dayType);
    final times = _hidePast ? all.where((t) => !_isPast(t)).toList() : all;
    final next = all.where((t) => !_isPast(t)).isEmpty || !_isToday
        ? null
        : all.firstWhere((t) => !_isPast(t));

    return Scaffold(
      appBar: AppBar(title: Text('Horaires • Ligne ${widget.line.number}')),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Boutons radio : direction
                  Row(
                    children: AppConstants.directions.entries.map((e) {
                      return Expanded(
                        child: RadioListTile<String>(
                          value: e.key,
                          groupValue: _direction,
                          onChanged: (v) => setState(() => _direction = v!),
                          title: Text(e.value),
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      );
                    }).toList(),
                  ),
                  Text(
                    _direction == 'aller'
                        ? '${widget.line.departure} → ${widget.line.arrival}'
                        : '${widget.line.arrival} → ${widget.line.departure}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  // Type de journée
                  Wrap(
                    spacing: 8,
                    children: AppConstants.dayTypes.entries.map((e) {
                      return ChoiceChip(
                        label: Text(e.value),
                        selected: _dayType == e.key,
                        onSelected: (_) => setState(() => _dayType = e.key),
                      );
                    }).toList(),
                  ),
                  // Case à cocher
                  CheckboxListTile(
                    value: _hidePast,
                    onChanged: (v) => setState(() => _hidePast = v ?? false),
                    title: const Text('Masquer les départs passés'),
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ],
              ),
            ),
          ),
          if (next != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.access_time_filled,
                      color: AppColors.accent, size: 20),
                  const SizedBox(width: 6),
                  Text('Prochain départ : $next',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 6, 16, 6),
            child: Text(
              'Appui : confirmer • Double appui : rappel rapide • Appui long : partager',
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: times.isEmpty
                ? const Center(child: Text('Aucun horaire disponible.'))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 2,
                    ),
                    itemCount: times.length,
                    itemBuilder: (context, i) {
                      final t = times[i];
                      return ScheduleCard(
                        time: t,
                        isPast: _isPast(t),
                        isNext: t == next,
                        onTap: () => _onTap(t),
                        onDoubleTap: () => _onDoubleTap(t),
                        onLongPress: () => _onLongPress(t),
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
}
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
