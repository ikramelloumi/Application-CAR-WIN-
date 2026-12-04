import '../models/bus_line.dart';

/// Les trois lignes disponibles (données intégrées au code).
const List<BusLine> linesData = [
  BusLine(
    number: '14',
    name: 'Ligne 14',
    departure: 'Beb Bhar',
    arrival: 'Route Matar',
    colorValue: 0xFF1565C0,
  ),
  BusLine(
    number: '25',
    name: 'Ligne 25',
    departure: 'Technopole Hay El Ons',
    arrival: 'Faculté des Lettres',
    colorValue: 0xFF2E7D32,
  ),
  BusLine(
    number: '24',
    name: 'Ligne 24',
    departure: 'Faculté de Droit',
    arrival: 'Faculté des Lettres',
    colorValue: 0xFFE65100,
  ),
];
