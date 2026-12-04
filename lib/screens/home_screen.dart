import 'package:flutter/material.dart';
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('CARWIN'),
        actions: [
          IconButton(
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
