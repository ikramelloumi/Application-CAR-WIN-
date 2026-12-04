import 'package:flutter/material.dart';

/// Une ligne de bus.
class BusLine {
  final String number;
  final String name;
  final String departure;
  final String arrival;
  final int colorValue;

  const BusLine({
    required this.number,
    required this.name,
    required this.departure,
    required this.arrival,
    required this.colorValue,
  });

  Color get color => Color(colorValue);
  String get route => '$departure  →  $arrival';
}
