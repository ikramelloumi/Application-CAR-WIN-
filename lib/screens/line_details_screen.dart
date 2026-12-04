import 'package:flutter/material.dart';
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
