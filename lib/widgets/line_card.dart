import 'package:flutter/material.dart';
import '../models/bus_line.dart';

/// Carte d'une ligne de bus (StatelessWidget : interface statique).
/// Appui simple -> détails ; appui long -> accès direct aux horaires.
class LineCard extends StatelessWidget {
  final BusLine line;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const LineCard({
    super.key,
    required this.line,
    required this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: line.color,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(line.number,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(line.name,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.trip_origin, size: 14),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(line.departure,
                              overflow: TextOverflow.ellipsis)),
                    ]),
                    const SizedBox(height: 2),
                    Row(children: [
                      const Icon(Icons.place, size: 14, color: Colors.red),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(line.arrival,
                              overflow: TextOverflow.ellipsis)),
                    ]),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
