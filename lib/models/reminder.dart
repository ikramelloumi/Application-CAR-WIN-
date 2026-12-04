/// Un rappel programmé par un utilisateur.
class Reminder {
  final int id; // identifiant aussi utilisé pour la notification
  final String userEmail;
  final String lineNumber;
  final String routeLabel;
  final String direction;
  final String dayType;
  final String departureTime;
  final DateTime notifyAt;

  const Reminder({
    required this.id,
    required this.userEmail,
    required this.lineNumber,
    required this.routeLabel,
    required this.direction,
    required this.dayType,
    required this.departureTime,
    required this.notifyAt,
  });

  bool get isPast => notifyAt.isBefore(DateTime.now());

  Map<String, dynamic> toMap() => {
        'id': id,
        'userEmail': userEmail,
        'lineNumber': lineNumber,
        'routeLabel': routeLabel,
        'direction': direction,
        'dayType': dayType,
        'departureTime': departureTime,
        'notifyAt': notifyAt.millisecondsSinceEpoch,
      };

  factory Reminder.fromMap(Map<String, dynamic> m) => Reminder(
        id: m['id'] as int,
        userEmail: m['userEmail'] as String,
        lineNumber: m['lineNumber'] as String,
        routeLabel: m['routeLabel'] as String,
        direction: m['direction'] as String,
        dayType: m['dayType'] as String,
        departureTime: m['departureTime'] as String,
        notifyAt: DateTime.fromMillisecondsSinceEpoch(m['notifyAt'] as int),
      );
}
