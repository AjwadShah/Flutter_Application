class Ride {
  final String id;
  final double distance;
  final int duration;
  final double averageSpeed;
  final double maxSpeed;
  final double calories;
  final DateTime date;

  Ride({
    required this.id,
    required this.distance,
    required this.duration,
    required this.averageSpeed,
    required this.maxSpeed,
    required this.calories,
    required this.date,
  });

  factory Ride.fromMap(String id, Map<String, dynamic> data) {
    return Ride(
      id: id,
      distance: (data['distance'] ?? 0).toDouble(),
      duration: (data['duration'] ?? 0).toInt(),
      averageSpeed: (data['averageSpeed'] ?? 0).toDouble(),
      maxSpeed: (data['maxSpeed'] ?? 0).toDouble(),
      calories: (data['calories'] ?? 0).toDouble(),
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}

class Timestamp {
  final DateTime _date;

  Timestamp(this._date);

  DateTime toDate() => _date;
}
