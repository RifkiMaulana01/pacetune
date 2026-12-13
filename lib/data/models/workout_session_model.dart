class WorkoutSessionModel {
  final String id;
  final String title;
  final String dateTime;
  final int durationSeconds;
  final double distanceKm;
  final String avgPace;
  final int avgHeartRate;
  final int maxHeartRate;
  final double zone2Percentage;

  WorkoutSessionModel({
    required this.id,
    required this.title,
    required this.dateTime,
    required this.durationSeconds,
    required this.distanceKm,
    required this.avgPace,
    required this.avgHeartRate,
    required this.maxHeartRate,
    required this.zone2Percentage,
  });

  // Mengubah data Map/Tabel dari SQLite menjadi Objek Dart untuk UI
  factory WorkoutSessionModel.fromMap(Map<String, dynamic> map) {
    return WorkoutSessionModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      dateTime: map['date_time'] ?? '',
      durationSeconds: map['duration_seconds'] ?? 0,
      distanceKm: (map['distance_km'] ?? 0.0).toDouble(),
      avgPace: map['avg_pace'] ?? "0'00\"",
      avgHeartRate: map['avg_heart_rate'] ?? 0,
      maxHeartRate: map['max_heart_rate'] ?? 0,
      zone2Percentage: (map['zone_2_percentage'] ?? 0.0).toDouble(),
    );
  }

  // Mengubah Objek Dart menjadi Map untuk disimpan kembali ke SQLite database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'date_time': dateTime,
      'duration_seconds': durationSeconds,
      'distance_km': distanceKm,
      'avg_pace': avgPace,
      'avg_heart_rate': avgHeartRate,
      'max_heart_rate': maxHeartRate,
      'zone_2_percentage': zone2Percentage,
    };
  }
}
