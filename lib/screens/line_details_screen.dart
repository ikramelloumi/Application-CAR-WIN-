import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/bus_line.dart';
import '../models/user.dart';
import '../routes/app_routes.dart';
import '../widgets/custom_button.dart';
import 'schedule_screen.dart';

/// Détails d'une ligne : itinéraire, carte (url_launcher) et partage.
class LineDetailsScreen extends StatelessWidget {
  final BusLine line;
  final User user;
  const LineDetailsScreen({super.key, required this.line, required this.user});

  /// Ouvre Google Maps (application ou navigateur) sur un lieu.
  Future<void> _openMap(BuildContext context, String place) async {
    final messenger = ScaffoldMessenger.of(context);
    final uri = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent('$place Sousse Tunisie')}');
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) {
      messenger.showSnackBar(
          const SnackBar(content: Text('Impossible d\'ouvrir la carte.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(line.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // En-tête coloré avec Stack
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 140,
                  width: double.infinity,
                  color: line.color,
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: -40,
                  child: Center(
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: line.color, width: 5),
                        boxShadow: const [
                          BoxShadow(color: Colors.black26, blurRadius: 8)
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(line.number,
                          style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: line.color)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 56),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: [
                          ListTile(
                            leading: const Icon(Icons.trip_origin,
                                color: Colors.green),
                            title: const Text('Point de départ'),
                            subtitle: Text(line.departure),
                            trailing: IconButton(
                              icon: const Icon(Icons.map_outlined),
                              onPressed: () => _openMap(context, line.departure),
                            ),
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading:
                                const Icon(Icons.place, color: Colors.red),
                            title: const Text('Destination'),
                            subtitle: Text(line.arrival),
                            trailing: IconButton(
                              icon: const Icon(Icons.map_outlined),
                              onPressed: () => _openMap(context, line.arrival),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomButton(
                    label: 'Consulter les horaires',
                    icon: Icons.schedule,
                    onPressed: () => AppRoutes.push(
                        context, ScheduleScreen(line: line, user: user)),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton.icon(
                        onPressed: () => _openMap(context, line.departure),
                        icon: const Icon(Icons.map),
                        label: const Text('Voir sur la carte'),
                      ),
                      TextButton.icon(
                        onPressed: () => Share.share(
                            'Ligne ${line.number} : ${line.departure} → ${line.arrival} (via CARWIN)'),
                        icon: const Icon(Icons.share),
                        label: const Text('Partager'),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Retour'),
                  ),
                ],
=======
import '../models/bus_line.dart';

class LineDetailsScreen extends StatelessWidget {
  const LineDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    BusLine? line;
    if (args is BusLine) {
      line = args;
    } else if (args is Map<String, dynamic> && args['line'] is BusLine) {
      line = args['line'] as BusLine;
    }

    if (line == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Line Details')),
        body: const Center(child: Text('No line selected')),
      );
    }

    final parts = line.route.split(' - ');
    final origin = parts.isNotEmpty ? parts.first : line.route;
    final destination = parts.length > 1 ? parts.last : '';

    return Scaffold(
      appBar: AppBar(
        title: Text(line.number),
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
                    Text(
                      line.number,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    Text('Origin: $origin'),
                    if (destination.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text('Destination: $destination'),
                    ],
                  ],
                ),
              ),
            ),
            const Spacer(),
            FilledButton(
              onPressed: () async {
                final reminder = await Navigator.pushNamed(
                  context,
                  '/schedule',
                  arguments: line,
                );
                if (reminder != null && context.mounted) {
                  Navigator.pop(context, reminder);
                }
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('View Schedules'),
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
              ),
            ),
          ],
        ),
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> 8b575de7cf363093485a300d5a4eec0ef7aa03d8
