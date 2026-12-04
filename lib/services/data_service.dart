import '../data/lines_data.dart';
import '../data/schedules_data.dart';
import '../models/bus_line.dart';

/// Accès aux lignes et horaires intégrés au code.
class DataService {
  List<BusLine> getLines() => linesData;

  List<String> getTimes(String lineNumber, String direction, String dayType) {
    return schedulesData[lineNumber]?[direction]?[dayType] ?? [];
  }
}
