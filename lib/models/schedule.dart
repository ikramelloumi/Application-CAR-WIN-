import 'bus_line.dart';

/// Un horaire choisi (ligne + direction + type de journée + heure).
/// Cet objet est passé en argument de constructeur d'un écran à l'autre.
class Schedule {
  final BusLine line;
  final String direction; // 'aller' ou 'retour'
  final String dayType; // 'ouvrable', 'samedi', ...
  final String time; // "08:15"

  const Schedule({
    required this.line,
    required this.direction,
    required this.dayType,
    required this.time,
  });

  String get from => direction == 'aller' ? line.departure : line.arrival;
  String get to => direction == 'aller' ? line.arrival : line.departure;
  String get routeLabel => '$from → $to';
}
